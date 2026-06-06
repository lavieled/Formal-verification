module fifo #(
  parameter int unsigned DEPTH = 64,  // number of entries
  parameter int unsigned WIDTH = 64   // data width
) (
  input  logic                 clk,
  input  logic                 rst,

  // Enqueue side (producer -> FIFO)
  input  logic                 enq_valid,
  output logic                 enq_ready,
  input  logic [WIDTH-1:0]     enq_data,

  // Dequeue side (FIFO -> consumer)
  output logic                 deq_valid,
  input  logic                 deq_ready,
  output logic [WIDTH-1:0]     deq_data,

  // Status
  output logic                 full,
  output logic                 empty
);

  // ------------------------------
  // Storage and pointers
  // ------------------------------
  localparam int unsigned PTRW = (DEPTH <= 1) ? 1 : $clog2(DEPTH);

  logic [WIDTH-1:0] mem [0:DEPTH-1];
  logic [PTRW-1:0]  wr_ptr, rd_ptr;
  logic [PTRW:0]    count;               // range 0..DEPTH

  // Handshake qualifies
  logic do_enq, do_deq;

  // ------------------------------
  // Flags & handshake
  // ------------------------------
  assign empty     = (count == 0);
  assign full      = (count == DEPTH);
  assign enq_ready = !full;
  assign deq_valid = !empty;

  assign do_enq = enq_valid && enq_ready;
  assign do_deq = deq_valid && deq_ready;

  // ------------------------------
  // Sequential logic
  // ------------------------------
  always_ff @(posedge clk or negedge rst) begin
    if (!rst) begin
      wr_ptr   <= '0;
      rd_ptr   <= '0;
      count    <= '0;
      deq_data <= '0;
    end else begin
      // write on enqueue
      if (do_enq) begin
        mem[wr_ptr] <= enq_data;
        wr_ptr      <= (wr_ptr == DEPTH-1) ? '0 : wr_ptr + 1'b1;
      end

      // read on dequeue (registered output)
      if (do_deq) begin
        deq_data <= mem[rd_ptr];
        rd_ptr   <= (rd_ptr == DEPTH-1) ? '0 : rd_ptr + 1'b1;
      end

      // count update
      unique case ({do_enq, do_deq})
        2'b10: count <= count + 1'b1;   // enqueue only
        2'b01: count <= count - 1'b1;   // dequeue only
        default: /* no change */ ;
      endcase
    end
  end

// Instructions:
// 1. Implement "property P;" below.
// 2. Use auxiliary code.
// 3. Do not change the name of the property (keep it "P").
// 4. Do not change the label of the assert (keep it "A").

// ==============================
// IMPLEMENT THE AUXILIARY CODE HERE
// ==============================
// pick input to follow
// jasper check for all possibiliteis
// track enqueue event number to watch 
logic [PTRW:0] watch_id;

//  enqueues since reset
logic [PTRW:0] enq_id;

logic                 watch_v;
logic [WIDTH-1:0]     watch_data;
logic [PTRW:0]        watch_dist;   // number of dequeues until watched item reaches head

always_ff @(posedge clk or negedge rst) begin
  if (!rst) begin
    enq_id     <= '0;
    watch_v    <= 1'b0;
    watch_data <= '0;
    watch_dist <= '0;
  end else begin
    // count enque
    if (do_enq)
      enq_id <= enq_id + {{PTRW{1'b0}}, 1'b1};

    // save watcher data when it the chosen id ( jasper will check all the possible id on diff runs)
    if (!watch_v && do_enq && (enq_id == watch_id)) begin
      watch_v    <= 1'b1;
      watch_data <= enq_data;

      // dist = num of items befor the wathced
      watch_dist <= count - (do_deq ? {{PTRW{1'b0}},1'b1} : '0);
    end

    if (watch_v && do_deq) begin
      if (watch_dist != '0)
        watch_dist <= watch_dist - {{PTRW{1'b0}},1'b1};
      else
        watch_v <= 1'b0; // watched item
    end
  end
end

// when the watched item reaches the head and a dequeue happens
// the dequeued data must match the saved enqueued data
property P;
  @(posedge clk) disable iff (!rst)
    (watch_v && (watch_dist == '0) && do_deq) |=> (deq_data == watch_data);
endproperty

A: assert property (P);

endmodule

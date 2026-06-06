module reqgnt(
    input logic clk,
    input logic rst,
    input logic req,
    input logic gnt
);

    // pend[i] == 1  a req i cycles is waiting for gnt"
    // there can be at most one new req per cycle
    logic [8:0] pend;

    // legal ages 2-8
    logic [8:0] elig;
    assign elig = pend & 9'b111111100;

    // pick  req to remove on gnt (we pick the oldest)
    logic [8:0] take;
    always_comb begin
        take = 9'b0;
        if      (elig[8]) take[8] = 1'b1;
        else if (elig[7]) take[7] = 1'b1;
        else if (elig[6]) take[6] = 1'b1;
        else if (elig[5]) take[5] = 1'b1;
        else if (elig[4]) take[4] = 1'b1;
        else if (elig[3]) take[3] = 1'b1;
        else if (elig[2]) take[2] = 1'b1;
    end

    //  observer state update:
    //  if gnt remove oldest req
    //  age all pending reqs by 1 cycle
    //  if req add new req at age 0
    always_ff @(posedge clk) begin
        if (rst) begin
            pend <= 9'b0;
        end else begin
            logic [8:0] base;
            logic [8:0] next_pend;

            base = pend;

            // remove req on gnt
            if (gnt)
                base = base & ~take;

            // age by 1
            next_pend = {base[7:0], 1'b0};

            // add new req
            if (req)
                next_pend[0] = 1'b1;

            pend <= next_pend;
        end
    end

    // observer assert
    // for testing logic must assume legal inputs 
/*  assume property (@(posedge clk) disable iff (rst)
    gnt |-> (|elig)
  );
  assume property (@(posedge clk) disable iff (rst)
    pend[8] |-> gnt
  );
*/
  property P;
  @(posedge clk) disable iff (rst)
    (gnt     |-> (|elig)) // no gnt withou waiting req
    and
    (pend[8] |-> gnt);          // req must get gnt on cycle 8 at most
endproperty

  A: assert property (P);

endmodule
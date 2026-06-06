analyze -sv09 fifo.sv
elaborate -bbox_a 4096
clock clk
reset ~rst
prove -all -iter 30
report -summary

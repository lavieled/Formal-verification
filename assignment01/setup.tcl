analyze -sv09 state_pkg.v
analyze -sv09 traffic_light.v
analyze -sv09 properties.v
elaborate
clock clk
reset rst

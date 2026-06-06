clear -all
analyze -sv09 {coop.sv}
elaborate -bbox_mul 1024 -top wrap
clock clk
reset rst

# Don't change anything above this line.

stopat {generator_i.id_cnt}
# free id_cnt to skip compare and add logic for generating msg id, faster to just check all possible id
# Don't change anything below this line.

check_return {prove -property {<embedded>::wrap.valid_id} -time_limit 300s -engine N -orch off} proven

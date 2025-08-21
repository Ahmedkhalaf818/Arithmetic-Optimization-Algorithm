vlib work
vlog SUB.v SUB_TB.v
vsim -voptargs=+acc work.SUB_TB
add wave *
run -all
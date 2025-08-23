vlib work
vlog CLA.v CLA_TB.v
vsim -voptargs=+acc work.CLA_TB
add wave *
run -all
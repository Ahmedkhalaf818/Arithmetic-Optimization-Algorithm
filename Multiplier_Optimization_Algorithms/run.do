vlib work
vlog  Booth.v Booth_TB.v
vsim -voptargs=+acc work.Booth_TB
add wave *


run -all


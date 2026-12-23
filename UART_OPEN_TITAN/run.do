vlib work
vlog uart_top.sv uart_top_tb.sv 
vsim -voptargs=\"+acc\" uart_top_tb
#add wave -r *
do wave.do
run -all
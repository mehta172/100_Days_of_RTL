vlib work
vlog uart_rx.sv uart_rx_tb.sv 
vsim -voptargs=\"+acc\" uart_rx_tb
#add wave -r *
do wave.do
run -all
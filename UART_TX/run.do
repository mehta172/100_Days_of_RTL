vlib work
vlog uart_tx.sv uart_tx_tb.sv 
vsim -voptargs=\"+acc\" uart_tx_tb
#add wave -r *
do wave.do
run -all
onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /uart_tx_tb/DUT/i_tx_clk
add wave -noupdate /uart_tx_tb/DUT/i_tx_rst
add wave -noupdate /uart_tx_tb/DUT/i_baud_tick
add wave -noupdate -radix hexadecimal /uart_tx_tb/DUT/r_baud_div
add wave -noupdate /uart_tx_tb/DUT/r_baud_tick
add wave -noupdate /uart_tx_tb/DUT/i_start_bit
add wave -noupdate /uart_tx_tb/DUT/i_data_in
add wave -noupdate /uart_tx_tb/DUT/o_tx_busy
add wave -noupdate /uart_tx_tb/DUT/o_tx_data_done
add wave -noupdate /uart_tx_tb/DUT/o_tx_data_out
add wave -noupdate /uart_tx_tb/DUT/indx
add wave -noupdate /uart_tx_tb/DUT/bit_indx
add wave -noupdate /uart_tx_tb/DUT/present_state
add wave -noupdate /uart_tx_tb/DUT/next_state
add wave -noupdate /uart_tx_tb/DUT/temp_data
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {961391 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {3276 ns}

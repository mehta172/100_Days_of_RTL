onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /uart_rx_tb/dut/i_rx_clk
add wave -noupdate /uart_rx_tb/dut/i_rx_rst
add wave -noupdate /uart_rx_tb/dut/i_tx_rx_data
add wave -noupdate /uart_rx_tb/dut/o_rx_busy
add wave -noupdate /uart_rx_tb/dut/o_rx_data
add wave -noupdate /uart_rx_tb/dut/o_rx_data_error
add wave -noupdate /uart_rx_tb/dut/o_rx_data_valid
add wave -noupdate /uart_rx_tb/dut/flag
add wave -noupdate /uart_rx_tb/dut/bit_index
add wave -noupdate /uart_rx_tb/dut/parity_bit
add wave -noupdate /uart_rx_tb/dut/present_state
add wave -noupdate /uart_rx_tb/dut/next_state
add wave -noupdate /uart_rx_tb/dut/temp_data
add wave -noupdate /uart_rx_tb/data1
add wave -noupdate /uart_rx_tb/data_error
add wave -noupdate /uart_rx_tb/rx_serial
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {53508 ps} 0}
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
WaveRestoreZoom {0 ps} {140438 ps}

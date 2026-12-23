onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group UART_TOP /uart_top_tb/DUT/i_clk
add wave -noupdate -expand -group UART_TOP /uart_top_tb/DUT/i_top_rst
add wave -noupdate -expand -group UART_TOP /uart_top_tb/DUT/i_top_start_bit
add wave -noupdate -expand -group UART_TOP /uart_top_tb/DUT/i_top_tx_data
add wave -noupdate -expand -group UART_TOP /uart_top_tb/DUT/o_data
add wave -noupdate -expand -group UART_TOP /uart_top_tb/DUT/o_data_error
add wave -noupdate -expand -group UART_TOP /uart_top_tb/DUT/o_data_valid
add wave -noupdate -expand -group UART_TOP /uart_top_tb/DUT/o_top_rx_busy
add wave -noupdate -expand -group UART_TOP /uart_top_tb/DUT/o_top_tx_busy
add wave -noupdate -expand -group UART_TOP /uart_top_tb/DUT/o_top_tx_data_done
add wave -noupdate -expand -group UART_TOP /uart_top_tb/DUT/w_rx_clk
add wave -noupdate -expand -group UART_TOP /uart_top_tb/DUT/w_top_tx_data
add wave -noupdate -expand -group UART_TOP /uart_top_tb/DUT/w_tx_clk
add wave -noupdate -expand -group UART_TX /uart_top_tb/DUT/DUT_Tx/i_tx_clk
add wave -noupdate -expand -group UART_TX /uart_top_tb/DUT/DUT_Tx/i_tx_rst
add wave -noupdate -expand -group UART_TX /uart_top_tb/DUT/DUT_Tx/i_start_bit
add wave -noupdate -expand -group UART_TX /uart_top_tb/DUT/DUT_Tx/i_tick_baud
add wave -noupdate -expand -group UART_TX /uart_top_tb/DUT/DUT_Tx/i_data_in
add wave -noupdate -expand -group UART_TX /uart_top_tb/DUT/DUT_Tx/o_tx_busy
add wave -noupdate -expand -group UART_TX /uart_top_tb/DUT/DUT_Tx/o_tx_data_done
add wave -noupdate -expand -group UART_TX /uart_top_tb/DUT/DUT_Tx/o_tx_data_out
add wave -noupdate -expand -group UART_TX /uart_top_tb/DUT/DUT_Tx/bit_indx
add wave -noupdate -expand -group UART_TX /uart_top_tb/DUT/DUT_Tx/next_state
add wave -noupdate -expand -group UART_TX /uart_top_tb/DUT/DUT_Tx/present_state
add wave -noupdate -expand -group UART_TX /uart_top_tb/DUT/DUT_Tx/temp_data
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/DUT_Rx/i_rx_clk
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/DUT_Rx/i_rx_rst
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/DUT_Rx/i_tick_baud
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/DUT_Rx/i_tx_rx_data
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/DUT_Rx/o_rx_busy
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/DUT_Rx/o_rx_data
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/DUT_Rx/o_rx_data_error
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/DUT_Rx/o_rx_data_valid
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/DUT_Rx/bit_index
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/DUT_Rx/parity_bit
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/DUT_Rx/next_state
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/DUT_Rx/present_state
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/DUT_Rx/temp_data
add wave -noupdate -expand -group BAUD_RATE_GEN /uart_top_tb/DUT/DUT_Baud/Baud_rate
add wave -noupdate -expand -group BAUD_RATE_GEN /uart_top_tb/DUT/DUT_Baud/Rate_rx
add wave -noupdate -expand -group BAUD_RATE_GEN /uart_top_tb/DUT/DUT_Baud/Rate_rx_cnt_width
add wave -noupdate -expand -group BAUD_RATE_GEN /uart_top_tb/DUT/DUT_Baud/Rate_tx
add wave -noupdate -expand -group BAUD_RATE_GEN /uart_top_tb/DUT/DUT_Baud/Rate_tx_cnt_width
add wave -noupdate -expand -group BAUD_RATE_GEN /uart_top_tb/DUT/DUT_Baud/clk_rate
add wave -noupdate -expand -group BAUD_RATE_GEN /uart_top_tb/DUT/DUT_Baud/i_clk
add wave -noupdate -expand -group BAUD_RATE_GEN /uart_top_tb/DUT/DUT_Baud/o_rx_clk
add wave -noupdate -expand -group BAUD_RATE_GEN /uart_top_tb/DUT/DUT_Baud/o_tx_clk
add wave -noupdate -expand -group BAUD_RATE_GEN /uart_top_tb/DUT/DUT_Baud/rx_counter
add wave -noupdate -expand -group BAUD_RATE_GEN /uart_top_tb/DUT/DUT_Baud/tx_counter
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {2701607443 ps} 0}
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
WaveRestoreZoom {0 ps} {59216314500 ps}

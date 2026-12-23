onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -group UART_TOP /uart_top_tb/DUT/clk_i
add wave -noupdate -group UART_TOP /uart_top_tb/DUT/frame_err
add wave -noupdate -group UART_TOP /uart_top_tb/DUT/parity_enable
add wave -noupdate -group UART_TOP /uart_top_tb/DUT/parity_odd
add wave -noupdate -group UART_TOP /uart_top_tb/DUT/rst_ni
add wave -noupdate -group UART_TOP /uart_top_tb/DUT/rx
add wave -noupdate -group UART_TOP /uart_top_tb/DUT/rx_data
add wave -noupdate -group UART_TOP /uart_top_tb/DUT/rx_enable
add wave -noupdate -group UART_TOP /uart_top_tb/DUT/rx_idle
add wave -noupdate -group UART_TOP /uart_top_tb/DUT/rx_parity_err
add wave -noupdate -group UART_TOP /uart_top_tb/DUT/rx_tick_baud
add wave -noupdate -group UART_TOP /uart_top_tb/DUT/rx_valid
add wave -noupdate -group UART_TOP /uart_top_tb/DUT/tick_baud_x16
add wave -noupdate -group UART_TOP /uart_top_tb/DUT/tx
add wave -noupdate -group UART_TOP /uart_top_tb/DUT/tx_data
add wave -noupdate -group UART_TOP /uart_top_tb/DUT/tx_enable
add wave -noupdate -group UART_TOP /uart_top_tb/DUT/tx_idle
add wave -noupdate -group UART_TOP /uart_top_tb/DUT/tx_parity
add wave -noupdate -group UART_TOP /uart_top_tb/DUT/tx_start
add wave -noupdate -group UART_TX /uart_top_tb/DUT/u_uart_tx/baud_div_q
add wave -noupdate -group UART_TX /uart_top_tb/DUT/u_uart_tx/bit_cnt_d
add wave -noupdate -group UART_TX /uart_top_tb/DUT/u_uart_tx/bit_cnt_q
add wave -noupdate -group UART_TX /uart_top_tb/DUT/u_uart_tx/clk_i
add wave -noupdate -group UART_TX /uart_top_tb/DUT/u_uart_tx/idle
add wave -noupdate -group UART_TX /uart_top_tb/DUT/u_uart_tx/parity_enable
add wave -noupdate -group UART_TX /uart_top_tb/DUT/u_uart_tx/rst_ni
add wave -noupdate -group UART_TX /uart_top_tb/DUT/u_uart_tx/sreg_d
add wave -noupdate -group UART_TX /uart_top_tb/DUT/u_uart_tx/sreg_q
add wave -noupdate -group UART_TX /uart_top_tb/DUT/u_uart_tx/tick_baud_q
add wave -noupdate -group UART_TX /uart_top_tb/DUT/u_uart_tx/tick_baud_x16
add wave -noupdate -group UART_TX /uart_top_tb/DUT/u_uart_tx/tx
add wave -noupdate -group UART_TX /uart_top_tb/DUT/u_uart_tx/tx_d
add wave -noupdate -group UART_TX /uart_top_tb/DUT/u_uart_tx/tx_enable
add wave -noupdate -group UART_TX /uart_top_tb/DUT/u_uart_tx/tx_q
add wave -noupdate -group UART_TX /uart_top_tb/DUT/u_uart_tx/wr
add wave -noupdate -group UART_TX /uart_top_tb/DUT/u_uart_tx/wr_data
add wave -noupdate -group UART_TX /uart_top_tb/DUT/u_uart_tx/wr_parity
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/baud_div_d
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/baud_div_q
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/bit_cnt_d
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/bit_cnt_q
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/clk_i
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/frame_err
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/idle
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/idle_d
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/idle_q
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/parity_enable
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/parity_odd
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/rst_ni
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/rx
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/rx_data
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/rx_enable
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/rx_parity_err
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/rx_valid
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/rx_valid_q
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/sreg_d
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/sreg_q
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/tick_baud
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/tick_baud_d
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/tick_baud_q
add wave -noupdate -expand -group UART_RX /uart_top_tb/DUT/u_uart_rx/tick_baud_x16
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {1240 ps} 0}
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
WaveRestoreZoom {0 ps} {4799 ps}

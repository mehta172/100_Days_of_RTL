onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /tb/DUT/i_clk
add wave -noupdate /tb/DUT/i_digit1
add wave -noupdate /tb/DUT/i_digit2
add wave -noupdate /tb/DUT/i_digit3
add wave -noupdate /tb/DUT/i_digit4
add wave -noupdate /tb/DUT/i_rst
add wave -noupdate /tb/DUT/o_dig_sel
add wave -noupdate /tb/DUT/o_seg_dis
add wave -noupdate /tb/DUT/r_bcd
add wave -noupdate /tb/DUT/r_count
add wave -noupdate /tb/DUT/r_scan
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
quietly wave cursor active 0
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

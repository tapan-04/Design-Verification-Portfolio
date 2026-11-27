onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /bidirectional_buffer_tb/a
add wave -noupdate /bidirectional_buffer_tb/b
add wave -noupdate /bidirectional_buffer_tb/control
add wave -noupdate /bidirectional_buffer_tb/tempa
add wave -noupdate /bidirectional_buffer_tb/tempb
add wave -noupdate /bidirectional_buffer_tb/a
add wave -noupdate /bidirectional_buffer_tb/b
add wave -noupdate /bidirectional_buffer_tb/control
add wave -noupdate /bidirectional_buffer_tb/tempa
add wave -noupdate /bidirectional_buffer_tb/tempb
add wave -noupdate /bidirectional_buffer_tb/dut/a
add wave -noupdate /bidirectional_buffer_tb/dut/b
add wave -noupdate /bidirectional_buffer_tb/dut/control
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {107 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 262
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ns} {60 ns}

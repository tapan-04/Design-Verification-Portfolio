onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /ripple_carry_adder_tb/a
add wave -noupdate /ripple_carry_adder_tb/b
add wave -noupdate /ripple_carry_adder_tb/cin
add wave -noupdate /ripple_carry_adder_tb/sum
add wave -noupdate /ripple_carry_adder_tb/cout
add wave -noupdate /ripple_carry_adder_tb/i
add wave -noupdate /ripple_carry_adder_tb/j
add wave -noupdate /ripple_carry_adder_tb/k
add wave -noupdate /ripple_carry_adder_tb/DUT/a
add wave -noupdate /ripple_carry_adder_tb/DUT/b
add wave -noupdate /ripple_carry_adder_tb/DUT/cin
add wave -noupdate /ripple_carry_adder_tb/DUT/sum
add wave -noupdate /ripple_carry_adder_tb/DUT/cout
add wave -noupdate /ripple_carry_adder_tb/DUT/c1
add wave -noupdate /ripple_carry_adder_tb/DUT/c2
add wave -noupdate /ripple_carry_adder_tb/DUT/c3
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ns} 0}
quietly wave cursor active 0
configure wave -namecolwidth 150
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
WaveRestoreZoom {4170 ns} {5170 ns}

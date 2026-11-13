onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix binary -childformat {{{/ripple_carry_adder_tb/a[3]} -radix binary} {{/ripple_carry_adder_tb/a[2]} -radix binary} {{/ripple_carry_adder_tb/a[1]} -radix binary} {{/ripple_carry_adder_tb/a[0]} -radix binary}} -subitemconfig {{/ripple_carry_adder_tb/a[3]} {-radix binary} {/ripple_carry_adder_tb/a[2]} {-radix binary} {/ripple_carry_adder_tb/a[1]} {-radix binary} {/ripple_carry_adder_tb/a[0]} {-radix binary}} /ripple_carry_adder_tb/a
add wave -noupdate -radix binary -childformat {{{/ripple_carry_adder_tb/b[3]} -radix binary} {{/ripple_carry_adder_tb/b[2]} -radix binary} {{/ripple_carry_adder_tb/b[1]} -radix binary} {{/ripple_carry_adder_tb/b[0]} -radix binary}} -subitemconfig {{/ripple_carry_adder_tb/b[3]} {-radix binary} {/ripple_carry_adder_tb/b[2]} {-radix binary} {/ripple_carry_adder_tb/b[1]} {-radix binary} {/ripple_carry_adder_tb/b[0]} {-radix binary}} /ripple_carry_adder_tb/b
add wave -noupdate -radix binary /ripple_carry_adder_tb/cin
add wave -noupdate -radix binary /ripple_carry_adder_tb/sum
add wave -noupdate -radix binary /ripple_carry_adder_tb/cout
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ns} 0}
quietly wave cursor active 0
configure wave -namecolwidth 323
configure wave -valuecolwidth 279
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
WaveRestoreZoom {4 ns} {12 ns}

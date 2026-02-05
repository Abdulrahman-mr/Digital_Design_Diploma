onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group Input /block1/A
add wave -noupdate -expand -group Input /block1/B
add wave -noupdate -expand -group Input /block1/C
add wave -noupdate -expand -group Input /block1/D
add wave -noupdate -expand -group Input /block1/E
add wave -noupdate -expand -group Input /block1/F
add wave -noupdate -expand -group Control /block1/sel
add wave -noupdate -expand -group Output -color {Medium Violet Red} /block1/out
add wave -noupdate -expand -group Output -color Violet /block1/out_bar
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {5 ns} 0}
quietly wave cursor active 1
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
WaveRestoreZoom {0 ns} {151 ns}
bookmark add wave bookmark0 {{0 ns} {128 ns}} 0

# Volatile isolated ZedBoard lab test. Requires idle JTAG-booted board.
set here [file dirname [file normalize [info script]]]
cd $here
source ps7_init.tcl
connect
after 2300
puts [jtag targets]
puts [targets]
if {![string match "*210248B77C8C*" [jtag targets]] || ![string match "*xc7z020*" [jtag targets]]} {error "Unexpected JTAG device"}
proc cpu0 {} {targets -set -filter {name =~ "*Cortex-A9*#0"}}
cpu0
rst -system
after 1800
cpu0
catch {stop}
ps7_init
mwr -force 0xE000A048 0
mwr -force 0xE000A284 3
mwr -force 0xE000A288 3
puts [mrd -force 0xE000A048]
puts [mrd -force 0xE000A284 2]
targets -set -filter {name =~ "xc7z020"}
fpga -file zed_zta.bit
after 500
cpu0
ps7_post_config
mwr -force 0xf8000008 0xdf0d
mwr -force 0xf8000240 1
after 30
mwr -force 0xf8000240 0
mwr -force 0xf8000004 0x767b
after 200
proc rd {addr} {return [expr {[mrd -force -value $addr] & 0xffffffff}]}
proc status {} {set s [expr {[rd 0xE000A068] & 255}];puts [format "EMIO status %02X" $s]; return $s}
mwr -force 0xE000A048 0
mwr -force 0xE000A284 3
mwr -force 0xE000A288 3
after 50
puts [mrd -force 0xE000A048]
puts [mrd -force 0xE000A284 2]
set st [status]
if {($st & 0xfe) != 0} {error "Core or probe already active"}
set lo [rd 0x1ffff000]
set hi [rd 0x1ffff004]
try {
 mwr -force 0x1ffff000 0x12345678
 mwr -force 0x1ffff004 0x5a544143
 puts [mrd -force 0x1ffff000 2]
 mwr -force 0xE000A048 2
 after 300
 set st [status]
 if {($st & 0xfc) != 0x18} {error "DDR signature test failed"}
 puts "PASS: HP0 read returned the expected 64-bit signature"
} finally {
 mwr -force 0xE000A048 0
 mwr -force 0x1ffff000 $lo
 mwr -force 0x1ffff004 $hi
}
set n 10000
set input pixels.bin
set output quiet_scores.bin
if {[lindex $argv 0] eq "demo"} {set n 1;set input demo.bin;set output demo_scores.bin}
dow arm.elf
dow -data firmware/validate.bin 0x10010000
dow -data model.bin 0x10100000
if {[file size $input] != $n*3072} {error "Pixel size mismatch"}
puts "Loading $input"
dow -data $input 0x11000000
for {set i 0} {$i<9} {incr i} {mwr -force [expr {0x10020000+4*$i}] 0}
mwr -force 0x10020014 $n
for {set i 0} {$i<26} {incr i} {mwr -force [expr {0x106f0000+4*$i}] 0}
mwr -force 0x106f0004 $n
con
after 40
if {[rd 0x106f0008]!=0xabc123} {error "observer failed"}
set start [clock milliseconds]
mwr -force 0xE000A048 1
puts "Waiting 305 s without JTAG sampling"
flush stdout
after 305000
if {[rd 0x10020000]!=0xc10dcafe || [rd 0x1002000c]!=$n || [status]!=0x7b} {puts [mrd -force 0x10020000 9];error "failed"}
for {set i 0} {$i<300 && [rd 0x10020020]!=1} {incr i} {after 100}
if {[rd 0x10020020]!=1} {error "checksum timeout"}
puts [format "FNV %08X %08X" [rd 0x10020018] [rd 0x1002001c]]
mrd -force -bin -file $output 0x10600000 [expr {($n*10+3)/4}]
stop
puts [mrd -force 0x106f0000 5]
if {[rd 0x106f000c]!=0 || [rd 0x106f0010]!=1} {error "lost marker"}
mrd -force -bin -file quiet_ticks.bin 0x10620000 [expr {$n*10}]
puts "Complete $n"
disconnect
exit



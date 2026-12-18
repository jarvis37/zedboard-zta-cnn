# Volatile isolated ZedBoard lab test. Requires idle JTAG-booted board.
set here [file dirname [file normalize [info script]]]
cd $here
source ps7_init.tcl
connect
after 2300
puts [jtag targets]
puts [targets]
set serial "210248B77C8C"
if {[info exists ::env(ZTA_BOARD_SERIAL)]} {set serial $::env(ZTA_BOARD_SERIAL)}
if {![string match "*$serial*" [jtag targets]] || ![string match "*xc7z020*" [jtag targets]]} {error "Unexpected JTAG device"}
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
dow -data firmware/stream.bin 0x10010000
dow -data model.bin 0x10100000
for {set i 0} {$i<26} {incr i} {mwr -force [expr {0x10020000+4*$i}] 0}
mwr -force 0xE000A048 1
after 200
if {[rd 0x10020000]!=0x434e4e00} {error "Firmware startup failed"}
puts READY
flush stdout
set seq 0
set pending 0
while {[gets stdin line]>=0 && $line ne "QUIT"} {
 if {$line ne "DRAIN"} {
  if {[string length $line]!=6144} {error "Bad frame size"}
  binary scan [binary format H* $line] iu* words
  mwr -force [expr {0x11000000+4096*($seq%2)}] $words
 }
 set completed $seq
 if {$pending} {
  set start [clock milliseconds]
  while {[rd 0x1002000c]!=$completed} {
   if {[clock milliseconds]-$start>2500} {error "No reply"}
   after 1
  }
  set out {}
  foreach v [mrd -force -value 0x10020040 10] {lappend out [expr {$v & 255}]}
 }
 if {$line ne "DRAIN"} {
  incr seq
  mwr -force 0x10020014 $seq
 }
 if {$pending} {puts "RESULT $completed $out"} else {puts "PRIMED"}
 set pending [expr {$line ne "DRAIN"}]
 flush stdout
}
mwr -force 0xE000A048 0
disconnect
exit

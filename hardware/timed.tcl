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
if {[llength $argv]!=1 || [lindex $argv 0] ni {test dma cnn hybrid}} {error "Specify test, dma or cnn"}
set mode [lindex $argv 0]
dow -data firmware/$mode.bin 0x10010000
if {$mode ne "dma"} {dow -data firmware/payload.bin 0x10100000}
for {set i 0} {$i<25} {incr i} {mwr -force [expr {0x10020000+4*$i}] 0}
puts [mrd -force 0x10010000 4]
set start [clock milliseconds]
mwr -force 0xE000A048 1
after 500
if {$mode in {cnn hybrid}} {
 for {set i 0} {$i<3600 && [rd 0x10020000]==0x434e4e00} {incr i} {
  if {$i%40==0} {puts [mrd -force 0x10020000 4]}
  after 50
 }
}
puts "$mode duration [expr {[clock milliseconds]-$start}] ms"
set st [status]
puts [mrd -force 0x10020000 25]
if {$st!=0x7b} {error "Unexpected bus status"}
if {$mode in {cnn hybrid}} {
 set f [open firmware/payload.bin rb]
 seek $f -100 end
 binary scan [read $f] cu* refs
 close $f
 set i 0
 set bad 0
 foreach v [mrd -force -value 0x10020010 100] {
  if {$v!=[lindex $refs $i]} {incr bad}
  incr i
 }
 puts [mrd -force 0x10020010 100]
 puts "$bad mismatches out of $i"
 if {$bad || $i!=100 || [rd 0x10020000]!=0xc10dcafe} {error "CNN failed"}
 puts "PASS $mode CNN 100 scores"
} elseif {$mode eq "test"} {
 if {[rd 0x10020000]!=0x600dcafe || [rd 0x1002000c]!=0} {error "Firmware test failed"}
 set i 0
 foreach hash [split [string trim [read [set f [open firmware/hashes.txt r]]]]] {
  if {[rd [expr {0x10020010+4*$i}]]!=$hash} {error "Hash mismatch $i"}
  incr i
 }
 close $f
 if {$i!=21} {error "Missing hashes"}
 puts "PASS DDR and 21 hashes"
} else {
 puts [mrd -force 0x10050000 4]
 puts [mrd -force 0x10060000 8]
 set i 0
 set bad 0
 foreach word [mrd -force -value 0x10060000 256] {
  for {set j 0} {$j<32} {incr j 8} {
   if {(($word>>$j)&255)!=($i<512?($i%64)+1:0)} {incr bad}
   incr i
  }
 }
 puts "Checked $i bytes, $bad errors"
 if {$bad || $i!=1024 || [rd 0x10020000]!=0xd00dcafe} {error "DMA test failed"}
 puts "PASS vector plus guard bytes"
}
disconnect
exit

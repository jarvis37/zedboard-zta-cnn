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
proc rd {a} {return [expr {[mrd -force -value $a]&0xffffffff}]}
set n 10000
set input pixels.bin
set tag timed
if {[lindex $argv 0] eq "demo"} {set n 1;set input demo.bin;set tag demo}
dow timed.elf
dow -data model.bin 0x10100000
if {[file size $input]!=$n*3072} {error "size"}
puts "Loading $input"
dow -data $input 0x11000000
for {set i 0} {$i<16} {incr i} {mwr -force [expr {0x10600000+4*$i}] 0}
mwr -force 0x10600014 $n
set start [clock milliseconds]
con
after 30
set last -1
while {[rd 0x10600000]==0x434e4e00} {
 set k [rd 0x1060000c]
 if {$k/250!=$last} {puts "Progress $k";flush stdout;set last [expr {$k/250}]}
 if {[clock milliseconds]-$start>2100000} {error "timeout"}
 if {$n==1} {after 2} else {after 50}
}
puts "Elapsed [expr {[clock milliseconds]-$start}] ms"
puts [mrd -force 0x10600000 13]
if {[rd 0x10600000]!=0xc10dcafe || [rd 0x1060000c]!=$n} {stop; puts [rrd pc];error "failed"}
for {set i 0} {$i<300 && [rd 0x10600020]!=1} {incr i} {after 100}
if {[rd 0x10600020]!=1} {error "checksum timeout"}
stop
puts [format "FNV %08X %08X" [rd 0x10600018] [rd 0x1060001c]]
mrd -force -bin -file ${tag}_scores.bin 0x10601000 [expr {($n*10+3)/4}]
mrd -force -bin -file ${tag}_cycles.bin 0x10620000 [expr {$n*9}]
puts "Complete $n"
disconnect
exit

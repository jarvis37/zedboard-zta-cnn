open_hw_manager
connect_hw_server -url localhost:3121
set cables [get_hw_targets -quiet *210248B77C8C*]
if {[llength $cables]!=1} {error "Check ZedBoard cable"}
current_hw_target [lindex $cables 0]
open_hw_target
set dev [get_hw_devices -quiet xc7z020*]
if {[llength $dev]!=1} {error "Check device"}
current_hw_device $dev
refresh_hw_device -update_hw_probes false $dev
set sm [get_hw_sysmons -of_objects $dev]
if {[llength $sm]!=1} {error "No system monitor"}
for {set i 0} {$i<5} {incr i} {
 refresh_hw_sysmon $sm
 foreach p [list_property $sm] {
  if {[string match "*TEMP*" $p]} {puts "SENSOR $i $p [get_property $p $sm]"}
 }
 after 1000
}
close_hw_target
disconnect_hw_server
close_hw_manager
exit

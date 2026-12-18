open_checkpoint final.dcp
foreach {sig level} {run 1 ready_n 1 probe 0 zta_i/cpu_inst/resetCtrl_systemReset 0} {
 set net [get_nets -quiet $sig]
 if {[llength $net]==1} {
 puts "CONSTRAIN $sig $level"
 set_switching_activity -static_probability $level -toggle_rate 0 $net
 }
}
set buf [get_nets -hier -filter {NAME =~ *run_reg_BUFG}]
foreach n $buf {puts "BUFFER $n [get_pins -of_objects $n -filter {DIRECTION == OUT}]"}
report_power -verbose -file active_power.rpt
report_power -advisory -file active_advisory.rpt
exit

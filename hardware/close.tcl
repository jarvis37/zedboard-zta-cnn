open_checkpoint routed.dcp
set jt [get_clocks dbg_tck]
set core [get_clocks clk_out1_fabric_clocks_0]
if {[llength $jt]!=1 || [llength $core]!=1} {error "Unexpected clocks"}
foreach {src dst count} [list $jt $core 3 $core $jt 34] {
 set paths [get_timing_paths -from $src -to $dst -max_paths 100 -nworst 1]
 if {[llength $paths]!=$count} {error "Review changed JTAG crossings"}
 foreach p $paths {
  set ep [get_property ENDPOINT_PIN $p]
  puts "JTAG endpoint $ep"
  if {![string match "zta_i/cpu_inst/*" $ep]} {error "Unexpected endpoint"}
 }
 set_max_delay -datapath_only 6.25 -from $src -to $dst
}
set fast [get_clocks clk_out2_fabric_clocks_0]
set_clock_uncertainty -hold 0.160 -from $core -to $fast
route_design -unroute
route_design
set_clock_uncertainty -hold 0.000 -from $core -to $fast
report_route_status -file routing.rpt
report_utilization -file final_util.rpt
report_drc -file drc.rpt
report_timing_summary -report_unconstrained -file signed_timing.rpt
report_cdc -details -file signed_cdc.rpt
report_exceptions -file exceptions.rpt
report_timing -from $jt -to $core -max_paths 3 -file jtag_in.rpt
report_timing -from $core -to $jt -max_paths 34 -file jtag_out.rpt
write_checkpoint -force final.dcp
if {[get_property SLACK [get_timing_paths -delay_type max -max_paths 1]] < 0 || [get_property SLACK [get_timing_paths -delay_type min -max_paths 1]] < 0} {error "Timing not met"}
write_bitstream -force zed_zta.bit
write_hw_platform -fixed -include_bit -force -file zed_zta_bit.xsa


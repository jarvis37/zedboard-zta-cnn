set root [pwd]
set_param general.maxThreads 4
open_project project/zed.xpr
cd HW/examples/GHRD
set f [open create_project.tcl r]
while {[gets $f line] >= 0} {
 if {[regexp {^read_(vhdl|verilog) +(\.\./\.\./[A-Za-z0-9_./]+)} $line -> lang path]} {add_files -norecurse [file normalize $path]}
}
close $f
cd $root
add_files -norecurse zed_zta.v
set_property top zed_zta [current_fileset]
set_property synth_checkpoint_mode None [get_files fabric.bd]
update_compile_order -fileset sources_1
report_compile_order -file order.rpt
synth_design -top zed_zta -part xc7z020clg484-1 -flatten_hierarchy rebuilt
set bbs [get_cells -quiet -hier -filter {IS_BLACKBOX == 1}]
puts "BLACKBOXES: $bbs"
if {[llength $bbs]} {error "Unresolved modules"}
report_utilization -file synth_util.rpt
report_utilization -hierarchical -file hierarchy.rpt
write_checkpoint -force synth.dcp
set tck [get_pins -quiet -hier -filter {REF_PIN_NAME == TCK && NAME =~ *bSCANE2*}]
if {[llength $tck] && ![llength [get_clocks -quiet -of_objects $tck]]} {create_clock -name dbg_tck -period 40 $tck}
report_clocks -file clocks.rpt
opt_design
place_design
report_utilization -file placed_util.rpt
phys_opt_design
route_design
write_checkpoint -force routed.dcp
report_route_status -file routing.rpt
report_utilization -file final_util.rpt
report_timing_summary -report_unconstrained -file timing.rpt
report_drc -file drc.rpt
report_cdc -file cdc.rpt
write_hw_platform -fixed -force -file zed_zta.xsa
if {[get_property SLACK [get_timing_paths -delay_type max -max_paths 1]] >= 0 && [get_property SLACK [get_timing_paths -delay_type min -max_paths 1]] >= 0} {
 write_bitstream -force zed_zta.bit
 write_hw_platform -fixed -include_bit -force -file zed_zta_bit.xsa
}
close_project

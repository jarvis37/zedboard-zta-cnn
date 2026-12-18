source bd.tcl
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

exit

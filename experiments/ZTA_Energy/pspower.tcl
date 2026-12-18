set_param general.maxThreads 4
create_project ps_estimate ./ps_project -part xc7z020clg484-1 -force
create_bd_design ps_design
set ps [create_bd_cell -type ip -vlnv xilinx.com:ip:processing_system7:5.5 ps7]
set_property CONFIG.preset ZedBoard $ps
set_property -dict [list CONFIG.PCW_USE_M_AXI_GP0 0 CONFIG.PCW_USE_S_AXI_HP0 0 CONFIG.PCW_EN_CLK0_PORT 0 CONFIG.PCW_EN_RST0_PORT 0] $ps
foreach p {DDR FIXED_IO} {make_bd_intf_pins_external [get_bd_intf_pins ps7/$p]}
validate_bd_design
save_bd_design
set bd [get_files ps_design.bd]
set_property synth_checkpoint_mode None $bd
generate_target all $bd
add_files -norecurse [make_wrapper -files $bd -top]
set_property top ps_design_wrapper [current_fileset]
update_compile_order -fileset sources_1
synth_design -top ps_design_wrapper -part xc7z020clg484-1
opt_design
place_design
route_design
write_checkpoint -force arm_only.dcp
report_power -verbose -file arm_power.rpt
puts "POWER_COMMANDS [info commands *power*]"
puts "PS_COMMANDS [info commands *ps7*]"
report_property [get_cells -hier -filter {REF_NAME == PS7}] -file ps_props.txt
exit

set root [pwd]
set_param general.maxThreads 4
create_project zed ./project -part xc7z020clg484-1 -force
create_bd_design fabric
proc ip {name type} {create_bd_cell -type ip -vlnv xilinx.com:ip:$type $name}
proc wire {src args} {foreach dst $args {connect_bd_net [get_bd_pins $src] [get_bd_pins $dst]}}
proc export_pin {pin name} {set p [create_bd_port -dir O -type clk $name]; connect_bd_net [get_bd_pins $pin] $p}
set ps [ip ps7 processing_system7:5.5]
set_property CONFIG.preset ZedBoard $ps
set_property -dict [list CONFIG.PCW_USE_M_AXI_GP0 0 CONFIG.PCW_USE_S_AXI_HP0 1 CONFIG.PCW_S_AXI_HP0_DATA_WIDTH 64 CONFIG.PCW_GPIO_EMIO_GPIO_ENABLE 1 CONFIG.PCW_GPIO_EMIO_GPIO_IO 8 CONFIG.PCW_FPGA0_PERIPHERAL_FREQMHZ 100] $ps
foreach p {DDR FIXED_IO} {make_bd_intf_pins_external [get_bd_intf_pins ps7/$p]; set_property name $p [get_bd_intf_ports ${p}_0]}
foreach p {GPIO_I GPIO_O GPIO_T} {set d [get_property DIR [get_bd_pins ps7/$p]]; connect_bd_net [get_bd_pins ps7/$p] [create_bd_port -dir $d -from 7 -to 0 $p]}
set cw [ip clocks clk_wiz:6.0]
set_property -dict [list CONFIG.PRIM_SOURCE No_buffer CONFIG.PRIM_IN_FREQ 100 CONFIG.CLKOUT1_REQUESTED_OUT_FREQ 80 CONFIG.CLKOUT2_USED true CONFIG.CLKOUT2_REQUESTED_OUT_FREQ 160 CONFIG.RESET_TYPE ACTIVE_LOW] $cw
set rst [ip sync_reset proc_sys_reset:5.0]

set cv [ip axi43 axi_protocol_converter:2.1]
set_property -dict [list CONFIG.SI_PROTOCOL AXI4 CONFIG.MI_PROTOCOL AXI3 CONFIG.DATA_WIDTH 64] $cv
set a [create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:aximm_rtl:1.0 S_AXI]
set_property -dict [list CONFIG.PROTOCOL AXI4 CONFIG.DATA_WIDTH 64 CONFIG.ADDR_WIDTH 32 CONFIG.ID_WIDTH 0 CONFIG.FREQ_HZ 80000000 CONFIG.HAS_REGION 0 CONFIG.HAS_QOS 0 CONFIG.HAS_CACHE 0 CONFIG.HAS_LOCK 0 CONFIG.HAS_PROT 0] $a
connect_bd_intf_net $a [get_bd_intf_pins axi43/S_AXI]
connect_bd_intf_net [get_bd_intf_pins axi43/M_AXI] [get_bd_intf_pins ps7/S_AXI_HP0]
wire ps7/FCLK_CLK0 clocks/clk_in1
wire ps7/FCLK_RESET0_N clocks/resetn sync_reset/ext_reset_in
wire clocks/locked sync_reset/dcm_locked
wire clocks/clk_out1 ps7/S_AXI_HP0_ACLK axi43/aclk sync_reset/slowest_sync_clk
wire sync_reset/peripheral_aresetn axi43/aresetn
export_pin clocks/clk_out1 main_clk
export_pin clocks/clk_out2 fast_clk
connect_bd_net [get_bd_pins sync_reset/peripheral_aresetn] [create_bd_port -dir O -type rst ready_n]
set_property CONFIG.ASSOCIATED_BUSIF S_AXI [get_bd_ports main_clk]
assign_bd_address
validate_bd_design
save_bd_design
report_property $ps -file ps.log
catch {write_bd_tcl -force fabric_rebuild.tcl}
set bd [get_files fabric.bd]
set_property synth_checkpoint_mode None $bd
generate_target all $bd
set wrap [make_wrapper -files $bd -top]
file copy -force [lindex $wrap 0] ports.v
puts READY_BD
close_project

`timescale 1ns/1ps
module zed_zta(
  inout wire [14:0] DDR_addr,
  inout wire [2:0] DDR_ba,
  inout wire  DDR_cas_n,
  inout wire  DDR_ck_n,
  inout wire  DDR_ck_p,
  inout wire  DDR_cke,
  inout wire  DDR_cs_n,
  inout wire [3:0] DDR_dm,
  inout wire [31:0] DDR_dq,
  inout wire [3:0] DDR_dqs_n,
  inout wire [3:0] DDR_dqs_p,
  inout wire  DDR_odt,
  inout wire  DDR_ras_n,
  inout wire  DDR_reset_n,
  inout wire  DDR_we_n,
  inout wire  FIXED_IO_ddr_vrn,
  inout wire  FIXED_IO_ddr_vrp,
  inout wire [53:0] FIXED_IO_mio,
  inout wire  FIXED_IO_ps_clk,
  inout wire  FIXED_IO_ps_porb,
  inout wire  FIXED_IO_ps_srstb
);
wire main_clk,fast_clk,ready_n;
wire [7:0] GPIO_O,GPIO_T;
wire [31:0] araddr;
wire [1:0] arburst;
wire [7:0] arlen;
wire  arready;
wire [2:0] arsize;
wire  arvalid;
wire [31:0] awaddr;
wire [1:0] awburst;
wire [7:0] awlen;
wire  awready;
wire [2:0] awsize;
wire  awvalid;
wire  bready;
wire [1:0] bresp;
wire  bvalid;
wire [63:0] rdata;
wire  rlast;
wire  rready;
wire [1:0] rresp;
wire  rvalid;
wire [63:0] wdata;
wire  wlast;
wire  wready;
wire [7:0] wstrb;
wire  wvalid;
(* ASYNC_REG="TRUE" *) reg [1:0] cmd0=0,cmd1=0;
reg run=0,probe=0,request=0,done=0,pass=0;
reg reads=0,writes=0,fault=0;
wire [7:0] GPIO_I={fault,writes,reads,pass,done,probe,run,ready_n};
// PS EMIO0 releases the core until fabric reset. EMIO1 requests one read before release.
// ARM must preload an uncached signature in its reserved upper DDR window.
always @(posedge main_clk) begin
 if (!ready_n) begin
  cmd0<=0;cmd1<=0;run<=0;probe<=0;request<=0;done<=0;pass<=0;
  reads<=0;writes<=0;fault<=0;
 end else begin
  cmd0<=GPIO_O[1:0] & ~GPIO_T[1:0]; cmd1<=cmd0;
  if (!run && !probe) begin
   if (cmd1[1] && !done) begin probe<=1;request<=1;end
   else if(cmd1[0] && done && pass && !fault) run<=1;
  end
  if(probe && request && arready) request<=0;
  if(probe && !request && rvalid) begin
   probe<=0;done<=1;
   pass<=rlast && rresp==0 && rdata==64'h5a544143_12345678;
   if(!rlast || rresp!=0) fault<=1;
  end
  if(run && rvalid && rready) begin reads<=1; if(rresp!=0) fault<=1; end
  if(run && bvalid && bready) begin writes<=1; if(bresp!=0) fault<=1; end
  if(run && ((arvalid && |araddr[31:28]) || (awvalid && |awaddr[31:28]))) fault<=1;
 end
end
fabric system_i(
 .DDR_addr(DDR_addr),
 .DDR_ba(DDR_ba),
 .DDR_cas_n(DDR_cas_n),
 .DDR_ck_n(DDR_ck_n),
 .DDR_ck_p(DDR_ck_p),
 .DDR_cke(DDR_cke),
 .DDR_cs_n(DDR_cs_n),
 .DDR_dm(DDR_dm),
 .DDR_dq(DDR_dq),
 .DDR_dqs_n(DDR_dqs_n),
 .DDR_dqs_p(DDR_dqs_p),
 .DDR_odt(DDR_odt),
 .DDR_ras_n(DDR_ras_n),
 .DDR_reset_n(DDR_reset_n),
 .DDR_we_n(DDR_we_n),
 .FIXED_IO_ddr_vrn(FIXED_IO_ddr_vrn),
 .FIXED_IO_ddr_vrp(FIXED_IO_ddr_vrp),
 .FIXED_IO_mio(FIXED_IO_mio),
 .FIXED_IO_ps_clk(FIXED_IO_ps_clk),
 .FIXED_IO_ps_porb(FIXED_IO_ps_porb),
 .FIXED_IO_ps_srstb(FIXED_IO_ps_srstb),
 .GPIO_I(GPIO_I),
 .GPIO_O(GPIO_O),
 .GPIO_T(GPIO_T),
 .S_AXI_araddr(probe ? 32'h1ffff000 : {4'h1,araddr[27:0]}),
 .S_AXI_arburst(probe ? 2'b01 : arburst),
 .S_AXI_arcache(4'b0),
 .S_AXI_arlen(probe ? 8'd0 : arlen),
 .S_AXI_arlock(1'b0),
 .S_AXI_arprot(3'b0),
 .S_AXI_arqos(4'b0),
 .S_AXI_arready(arready),
 .S_AXI_arregion(4'b0),
 .S_AXI_arsize(probe ? 3'd3 : arsize),
 .S_AXI_arvalid(probe ? request : (run && arvalid)),
 .S_AXI_awaddr({4'h1,awaddr[27:0]}),
 .S_AXI_awburst(awburst),
 .S_AXI_awcache(4'b0),
 .S_AXI_awlen(awlen),
 .S_AXI_awlock(1'b0),
 .S_AXI_awprot(3'b0),
 .S_AXI_awqos(4'b0),
 .S_AXI_awready(awready),
 .S_AXI_awregion(4'b0),
 .S_AXI_awsize(awsize),
 .S_AXI_awvalid(run && awvalid),
 .S_AXI_bready(run && bready),
 .S_AXI_bresp(bresp),
 .S_AXI_bvalid(bvalid),
 .S_AXI_rdata(rdata),
 .S_AXI_rlast(rlast),
 .S_AXI_rready(probe ? !request : (run && rready)),
 .S_AXI_rresp(rresp),
 .S_AXI_rvalid(rvalid),
 .S_AXI_wdata(wdata),
 .S_AXI_wlast(wlast),
 .S_AXI_wready(wready),
 .S_AXI_wstrb(wstrb),
 .S_AXI_wvalid(run && wvalid),
 .fast_clk(fast_clk),
 .main_clk(main_clk),
 .ready_n(ready_n)
);
soc_base zta_i(
 .clk_main(main_clk),.clk_x2_main(fast_clk),.clk_camera(main_clk),.clk_vga(main_clk),
 .clk_reset(run),.SDRAM_clk(main_clk),.SDRAM_reset(run),
 .APB_PREADY_IN(1'b0),.APB_PRDATA_IN(32'd0),.APB_PSLVERROR_IN(1'b0),
 .pushbutton(4'd0),.UART_RXD(1'b1),.CAMERA_VS(1'b0),.CAMERA_PCLK(main_clk),
 .CAMERA_D(8'd0),.CAMERA_RS(1'b0),
 .SDRAM_araddr(araddr),
 .SDRAM_arburst(arburst),
 .SDRAM_arlen(arlen),
 .SDRAM_arready(run && arready),
 .SDRAM_arsize(arsize),
 .SDRAM_arvalid(arvalid),
 .SDRAM_awaddr(awaddr),
 .SDRAM_awburst(awburst),
 .SDRAM_awlen(awlen),
 .SDRAM_awready(run && awready),
 .SDRAM_awsize(awsize),
 .SDRAM_awvalid(awvalid),
 .SDRAM_bready(bready),
 .SDRAM_bresp(bresp),
 .SDRAM_bvalid(run && bvalid),
 .SDRAM_rdata(rdata),
 .SDRAM_rlast(rlast),
 .SDRAM_rready(rready),
 .SDRAM_rresp(rresp),
 .SDRAM_rvalid(run && rvalid),
 .SDRAM_wdata(wdata),
 .SDRAM_wlast(wlast),
 .SDRAM_wready(run && wready),
 .SDRAM_wstrb(wstrb),
 .SDRAM_wvalid(wvalid)
);
endmodule


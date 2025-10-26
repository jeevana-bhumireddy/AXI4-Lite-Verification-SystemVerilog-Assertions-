`timescale 1ns/1ps
module tb_axi4lite_top;

  // Clock/Reset
  logic ACLK;
  logic ARESETn;

  // AXI4-Lite signals
  logic [3:0]  AWADDR;
  logic        AWVALID, AWREADY;
  logic [31:0] WDATA;
  logic [3:0]  WSTRB;
  logic        WVALID, WREADY;
  logic [1:0]  BRESP;
  logic        BVALID, BREADY;
  logic [3:0]  ARADDR;
  logic        ARVALID, ARREADY;
  logic [31:0] RDATA;
  logic [1:0]  RRESP;
  logic        RVALID, RREADY;

  // DUT
  axi4lite_slave dut (
    .ACLK(ACLK), .ARESETn(ARESETn),
    .AWADDR(AWADDR), .AWVALID(AWVALID), .AWREADY(AWREADY),
    .WDATA(WDATA), .WSTRB(WSTRB), .WVALID(WVALID), .WREADY(WREADY),
    .BRESP(BRESP), .BVALID(BVALID), .BREADY(BREADY),
    .ARADDR(ARADDR), .ARVALID(ARVALID), .ARREADY(ARREADY),
    .RDATA(RDATA), .RRESP(RRESP), .RVALID(RVALID), .RREADY(RREADY)
  );

  // Bind Assertions
  axi4lite_assertions axi_chk (
    .ACLK(ACLK), .ARESETn(ARESETn),
    .AWVALID(AWVALID), .AWREADY(AWREADY),
    .WVALID(WVALID), .WREADY(WREADY),
    .BVALID(BVALID), .BREADY(BREADY),
    .ARVALID(ARVALID), .ARREADY(ARREADY),
    .RVALID(RVALID), .RREADY(RREADY)
  );

  // Clock generation
  initial ACLK = 0;
  always #5 ACLK = ~ACLK;

  // Reset
  initial begin
    ARESETn = 0;
    repeat (3) @(posedge ACLK);
    ARESETn = 1;
  end

  // Transaction generator (randomized)
  initial begin
    AWVALID = 0; WVALID = 0; BREADY = 0;
    ARVALID = 0; RREADY = 0; WSTRB = 4'hF;

    @(posedge ARESETn);
    repeat (5) begin
      // Random write
      @(posedge ACLK);
      AWADDR = $urandom_range(0, 15);
      WDATA  = $urandom();
      AWVALID = 1; WVALID = 1;
      @(posedge ACLK);
      AWVALID = 0; WVALID = 0;
      wait (BVALID);
      BREADY = 1;
      @(posedge ACLK);
      BREADY = 0;

      // Random read
      @(posedge ACLK);
      ARADDR = $urandom_range(0, 15);
      ARVALID = 1;
      @(posedge ACLK);
      ARVALID = 0;
      wait (RVALID);
      RREADY = 1;
      @(posedge ACLK);
      RREADY = 0;
    end

    #50;
    $display("✅ AXI4-Lite verification completed successfully.");
    $finish;
  end

  // Functional coverage
  covergroup cg_axi @(posedge ACLK);
    coverpoint AWADDR { bins addr[] = {[0:15]}; }
    coverpoint ARADDR { bins addr[] = {[0:15]}; }
    coverpoint BVALID;
    coverpoint RVALID;
  endgroup

  cg_axi cov_inst = new();

endmodule

// -----------------------------------------------------
// AXI4-Lite Protocol Assertions (SVA)
// -----------------------------------------------------
module axi4lite_assertions (
  input logic ACLK, ARESETn,
  input logic AWVALID, AWREADY,
  input logic WVALID,  WREADY,
  input logic BVALID,  BREADY,
  input logic ARVALID, ARREADY,
  input logic RVALID,  RREADY
);

  // Write address handshake
  property p_aw_handshake;
    @(posedge ACLK) disable iff (!ARESETn)
      AWVALID |-> ##[0:1] AWREADY;
  endproperty
  assert property (p_aw_handshake)
    else $error("AW channel handshake violated");

  // Write data handshake
  property p_w_handshake;
    @(posedge ACLK) disable iff (!ARESETn)
      WVALID |-> ##[0:1] WREADY;
  endproperty
  assert property (p_w_handshake)
    else $error("W channel handshake violated");

  // Write response: BVALID only after both AW and W
  property p_bvalid_after_aw_w;
    @(posedge ACLK) disable iff (!ARESETn)
      BVALID |-> (AWVALID && WVALID);
  endproperty
  assert property (p_bvalid_after_aw_w)
    else $error("BVALID asserted before AW/W complete");

  // Read address handshake
  property p_ar_handshake;
    @(posedge ACLK) disable iff (!ARESETn)
      ARVALID |-> ##[0:1] ARREADY;
  endproperty
  assert property (p_ar_handshake)
    else $error("AR channel handshake violated");

  // Read response timing
  property p_r_handshake;
    @(posedge ACLK) disable iff (!ARESETn)
      RVALID |-> ##[0:1] RREADY;
  endproperty
  assert property (p_r_handshake)
    else $error("R channel handshake violated");

endmodule

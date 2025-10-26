// -----------------------------------------------------
// Simple AXI4-Lite Slave (for Verification)
// -----------------------------------------------------
module axi4lite_slave #(
  parameter ADDR_WIDTH = 4,
  parameter DATA_WIDTH = 32
)(
  input  logic                    ACLK,
  input  logic                    ARESETn,
  // Write address channel
  input  logic [ADDR_WIDTH-1:0]   AWADDR,
  input  logic                    AWVALID,
  output logic                    AWREADY,
  // Write data channel
  input  logic [DATA_WIDTH-1:0]   WDATA,
  input  logic [3:0]              WSTRB,
  input  logic                    WVALID,
  output logic                    WREADY,
  // Write response channel
  output logic [1:0]              BRESP,
  output logic                    BVALID,
  input  logic                    BREADY,
  // Read address channel
  input  logic [ADDR_WIDTH-1:0]   ARADDR,
  input  logic                    ARVALID,
  output logic                    ARREADY,
  // Read data channel
  output logic [DATA_WIDTH-1:0]   RDATA,
  output logic [1:0]              RRESP,
  output logic                    RVALID,
  input  logic                    RREADY
);

  logic [DATA_WIDTH-1:0] mem [0:(1<<ADDR_WIDTH)-1];

  // Write handshake
  always_ff @(posedge ACLK or negedge ARESETn) begin
    if (!ARESETn) begin
      AWREADY <= 0;
      WREADY  <= 0;
      BVALID  <= 0;
      BRESP   <= 2'b00;
    end else begin
      AWREADY <= (AWVALID && !AWREADY);
      WREADY  <= (WVALID  && !WREADY);
      if (AWVALID && WVALID && !BVALID) begin
        mem[AWADDR] <= WDATA;
        BVALID <= 1;
        BRESP  <= 2'b00; // OKAY
      end else if (BVALID && BREADY)
        BVALID <= 0;
    end
  end

  // Read handshake
  always_ff @(posedge ACLK or negedge ARESETn) begin
    if (!ARESETn) begin
      ARREADY <= 0;
      RVALID  <= 0;
      RRESP   <= 2'b00;
      RDATA   <= '0;
    end else begin
      ARREADY <= (ARVALID && !ARREADY);
      if (ARVALID && !RVALID) begin
        RVALID <= 1;
        RDATA  <= mem[ARADDR];
        RRESP  <= 2'b00; // OKAY
      end else if (RVALID && RREADY)
        RVALID <= 0;
    end
  end

endmodule

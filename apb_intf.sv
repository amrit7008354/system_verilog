interface intf(input pclk,prst);
  logic [31:0]paddr;
  logic psel;
  logic pen;
  logic  pwrite;
  logic [3:0]pstrb;
  logic pslvr;
  logic [2:0]proct;
  logic [31:0]pwdata;
  logic  pready;
  logic  [31:0]prdata;  

endinterface
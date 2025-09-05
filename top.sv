module top;
  reg pclk;
  reg prst;
  intf pif(pclk,prst);
  always #5 pclk=~pclk;
  apb #(.DEPTH(DEPTH)) dut(

    .pclk(pif.pclk),
    .prst(pif.prst),
    .paddr(pif.paddr),
    .psel(pif.psel),
    .pen(pif.pen),
    .pwrite(pif.pwrite),
    .pstrb(pif.pstrb),
    .pslvr(pif.pslvr),
    .proct(pif.proct),
    .pwdata(pif.pwdata),
    .pready(pif.pready),
    .prdata(pif.prdata));         
  initial begin
    pclk=0;
    prst=0;
    repeat(2)@(posedge pclk);
    pclk=1;
    prst=1;
  end
  initial begin
    uvm_config_db #(virtual intf)::set(null,"*","vif",pif);
  end
  initial begin
    run_test("callback_test");
  end
  
  initial begin
    $dumpfile("dump.vcd");
    $dumpvars();
  end
endmodule






















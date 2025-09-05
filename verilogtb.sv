// `timescale 1ns / 1ps

// module apb_tb;
//   reg         pclk;
//   reg         prst;
//   reg  [31:0] paddr;
//   reg psel;
//   reg [3:0] pstrb;
//   reg pen;
//   reg pwrite;
//   reg pslvr;
//   reg  [31:0]  pwdata;
//   wire        pready;
//   wire [31:0] prdata;
//   reg [31:0] rdata;
//   reg [31:0]data_out;
//   reg [2:0]proct;



//   apb dut (
//     .pclk(pclk),
//     .prst(prst),
//     .paddr(paddr),
//     .psel(psel),
//     .pen(pen),
//     .pwrite(pwrite),
//     .pstrb(pstrb),
//     .pwdata(pwdata),
//     .pready(pready),
//     .prdata(prdata),
//     .pslvr(pslvr),
//     .proct(proct)
//   );
//   initial begin
//     pclk = 0;
//     forever #5pclk = ~pclk;
//   end
//   initial begin
//     pstrb=0;
//     prst = 0;
//     psel = 0;
//     pen = 0;
//     pwrite = 0;
//     paddr = 0;
//     pwdata = 0;
//     proct=0;
    


//     #10 prst = 1;
//   end


//   task apb_read(input [31:0]addr,output [31:0] data_out);
//     begin 
//       @(posedge pclk);
//       paddr<= addr;
//       pwrite<=0;
//       psel<=1;
//       pen<=0;
//       @(posedge pclk);
//       pen<=1;
//       wait (pready);
//       @(posedge pclk);
//       data_out=prdata;
//       psel<=0;
//       pen<= 0;
//     end
//   endtask
//   task apb_write(input [31:0] addr, input [31:0] data);
//   begin
//     @(posedge pclk);  
//     proct = $urandom_range(0,7);
//            $display("proct=%b",proct);
//       paddr  <= addr;
//     pwdata <= data;    
    
//     pwrite <= 1;
//     psel   <= 1;
//     pen    <= 0;
//     pstrb  <= 4'b0011;

//     @(posedge pclk);
//     pen <= 1;
//     wait(pready);
//     @(posedge pclk);
//     psel   <= 0;
//     pen    <= 0;
//     pwrite <= 0;
//   end
// endtask

  



//   initial begin
//     wait(prst==1);
//     #10;
//     $display("Starting APB Test...");
//     apb_write(4,32'habcd12ef);

//     #1;
//     apb_read(4,rdata);

//     #20;
//     apb_write(8,6587698);
//     #20;
//     apb_read(8,rdata);
//     #20;

//     apb_write(15,777777);
//     #20;
//     apb_read(15,rdata);
//     #500;
//     $finish;
//   end
//   initial begin
//     $dumpfile("sam.vcd");
//     $dumpvars;
//   end
// endmodule






// $display("Read data from address 4 = %b", rdata[1:0]);
//     if (rdata[1:0] == 2'b11)
//       $display("TEST PASSED");
//     else
//       $display("TEST FAILED");
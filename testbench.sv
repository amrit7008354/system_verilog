`include "uvm_pkg.sv"
import uvm_pkg::*;

typedef class cb_driver;
`include "common.sv"
`include "apb_intf.sv"
`include "apb_tx.sv"
`include "apb_mon.sv"
`include "apb_cov.sv"
`include "cb_driver.sv"
`include "apb_drv.sv"
`include "apb_seq.sv"
`include "apb_sqr.sv"
`include "apb_agent.sv"
`include "vir_sqr.sv"
`include "vir_seq.sv"
`include "apb_sbd.sv"
`include "apb_env.sv"
`include "apb_test.sv"
`include "top.sv"







// $display("Read data from address 4 = %b", rdata[1:0]);
//     if (rdata[1:0] == 2'b11)
//       $display("TEST PASSED");
//     else
//       $display("TEST FAILED");
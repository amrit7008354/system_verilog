class vir_sqr extends uvm_sequencer #(apb_tx);
  `uvm_component_utils(vir_sqr)
  `COMP
  vir_1wr_sqr wr1_sqr;
  vir_1rd_sqr rd1_sqr;
endclass
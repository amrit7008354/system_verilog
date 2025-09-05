class vir_seq extends uvm_sequence#(apb_tx);
  `uvm_object_utils(vir_seq)
  `OBJ
  `uvm_declare_p_sequencer(vir_sqr)
  task body();
    vir_1wr_seq wr1_seq;
    vir_1rd_seq rd1_seq;
    `uvm_do_on(wr1_seq,p_sequencer.wr1_sqr)
    `uvm_do_on(rd1_seq,p_sequencer.rd1_sqr)
  endtask
endclass
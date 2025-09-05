class apb_tx extends uvm_sequence_item;
  rand logic [31:0]paddr;
  rand logic pwrite;
  rand logic[3:0]pstrb;
  rand logic[2:0]proct;
  rand logic[31:0]pwdata;
  logic pready;
  logic pslvr;

  logic [31:0]prdata;
  `uvm_object_utils_begin(apb_tx)
  `uvm_field_int(paddr,UVM_ALL_ON)
  `uvm_field_int(pwrite,UVM_ALL_ON)
  `uvm_field_int(pstrb,UVM_ALL_ON)
  `uvm_field_int(proct,UVM_ALL_ON)
  `uvm_field_int(pready,UVM_ALL_ON)
  `uvm_field_int(pwdata,UVM_ALL_ON)
  `uvm_field_int(prdata,UVM_ALL_ON)
  `uvm_field_int(pslvr,UVM_ALL_ON)
  `uvm_object_utils_end
  `OBJ
endclass



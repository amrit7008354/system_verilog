class cb_driver extends uvm_callback;
  `uvm_object_utils(cb_driver)
  function new(string name = "");
    super.new(name);
  endfunction
  
  
  virtual task modify(apb_tx tx,virtual intf vif);
  endtask
endclass
class derived_drv extends cb_driver;
  `uvm_object_utils(derived_drv)
//   virtual intf vif;
  function new(string name = "");
    super.new(name);
  endfunction
  
virtual task modify(apb_tx tx,virtual intf vif);
    `uvm_info("inside derived","inside derived",UVM_NONE)
    if(vif.paddr==32'h0000_0008)  
      $display("error ejection");
  endtask
endclass
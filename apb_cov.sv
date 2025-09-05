class apb_cov extends uvm_subscriber#(apb_tx);
  `uvm_component_utils(apb_cov)
  
  apb_tx tx;
  covergroup cg;
    coverpoint tx.paddr;
    coverpoint tx.pwrite;
//     coverpoint tx.pen;
//     coverpoint tx.psel;
    coverpoint tx.proct;
    coverpoint tx.pstrb;
  endgroup
  function new(string name="",uvm_component parent);
    super.new(name,parent);
    cg=new();
  endfunction
    
  function void report_phase(uvm_phase phase);
    $display("%0.2f",cg.get_coverage());
  endfunction
  
  
  virtual function void write(apb_tx t);
    $cast(tx,t);
    cg.sample();    
  endfunction
  
endclass
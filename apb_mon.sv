class apb_mon extends uvm_monitor;
  `uvm_component_utils(apb_mon)
  `COMP
  apb_tx t;
  uvm_analysis_port #(apb_tx) ap_port;
  virtual intf vif;
  function void build_phase(uvm_phase phase);
    assert(uvm_config_db#(virtual intf)::get(this,"*","vif",vif));
    ap_port=new("ap_port",this); 
    t=apb_tx::type_id::create("t");
  endfunction
  task run_phase(uvm_phase phase);
    forever begin
      @(posedge vif.pclk);
      if(vif.psel && vif.pen && vif.pready)begin
        t.pwrite= vif.pwrite;
        t.paddr = vif.paddr;
        t.pstrb = vif.pstrb;
        t.proct = vif.proct;
        t.pready= vif.pready;
        t.pslvr = vif.pslvr;
        if(vif.pwrite)
          t.pwdata=vif.pwdata;
        if (!vif.pwrite)
          t.prdata = vif.prdata;
         t.print();

        ap_port.write(t);
        $display("monitor");
      end
    end
  endtask
endclass
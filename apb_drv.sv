class apb_drv extends uvm_driver#(apb_tx);
  `uvm_component_utils(apb_drv)
  `COMP
  `uvm_register_cb(apb_drv,cb_driver)
  uvm_factory factory=uvm_factory::get();
  virtual intf vif;
  bit [7:0]data;
  uvm_object_wrapper t_t;
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    assert(uvm_config_db#(virtual intf)::get(this,"*","vif",vif));
  endfunction
  task run_phase(uvm_phase phase);
    wait(vif.prst==1);
    forever begin      
      seq_item_port.get_next_item(req);
      req.print();     
      drive_crc(req);
      seq_item_port.item_done();
    end
  endtask
  function void check_phase(uvm_phase phase);
    super.check_phase(phase);
    t_t=factory.find_override_by_type(apb_tx::get_type(),get_full_name());
    `uvm_info("DRV BUILD PHASE",$sformatf("value is=%p",t_t),UVM_NONE)
  endfunction
  //  task drive(apb_tx tx);
  //   @(posedge vif.pclk);
  //   vif.paddr  <= tx.paddr;
  //   vif.pwrite <= tx.pwrite; 
  //   vif.pstrb  <= tx.pstrb;
  //   vif.proct  <= tx.proct;
  //    if(tx.pwrite) begin
  //      vif.pwdata <= tx.pwdata; end 
  //    else vif.pwdata<=0; // set early even for reads (safe default)
  //   vif.psel   <= 1;
  //   vif.pen    <= 0;

  //   @(posedge vif.pclk);
  //   vif.pen    <= 1;

  //   wait(vif.pready == 1);
  //   tx.pready  = vif.pready;
  //   //tx.pslvr   = vif.pslvr;

  //   if (!tx.pwrite)
  //     tx.prdata = vif.prdata;
  //    tx.pslvr   = vif.pslvr;

  //   @(posedge vif.pclk);
  //   vif.paddr   <= 0;
  //   vif.pwrite  <= 0;
  //   vif.pwdata  <= 0;
  //   vif.pstrb   <= 0;
  //   vif.psel    <= 0;
  //   vif.pen     <= 0;
  //   vif.proct   <= 0;
  // endtask
  //////crc
  task drive_crc(apb_tx tx);
    reg[31:0] data;
    @(posedge vif.pclk);
    vif.paddr  <= tx.paddr;
    vif.pwrite <= tx.pwrite;
    vif.pstrb  <= tx.pstrb;
    vif.proct  <= tx.proct;
    `uvm_do_callbacks(apb_drv,cb_driver,modify(req,vif))
    
    if(tx.pwrite) begin
      //vif.pwdata <= tx.pwdata;
      //@(posedge pclk);
      //paddr = paddr%32;
      //data=$urandom;
      //vif.pwdata<=tx.pwdata;

      for(int i=0;i<4;i++)begin
        if(tx.pstrb[i]==0)
          tx.pwdata[8*i+:8]=0; 
      end


      data= tx.pwdata[7:0]^tx.pwdata[15:8]^tx.pwdata[23:16];
      //vif.pwdata<=tx.pwdata;
      //       vif.pwdata= {data};
      tx.pwdata[31:24]=data;
      vif.pwdata<=tx.pwdata;
    end 
    else vif.pwdata<=0; // set early even for reads (safe default)
    vif.psel   <= 1;
    vif.pen    <= 0;

    @(posedge vif.pclk);
    vif.pen    <= 1;

    wait(vif.pready == 1);
    tx.pready  = vif.pready;
    tx.pslvr   = vif.pslvr;

    if (!tx.pwrite)
      tx.prdata = vif.prdata;
    //tx.pslvr   = vif.pslvr;

    @(posedge vif.pclk);
    vif.paddr   <= 0;
    vif.pwrite  <= 0;
    vif.pwdata  <= 0;
    vif.pstrb   <= 0;
    vif.psel    <= 0;
    vif.pen     <= 0;
    vif.proct   <= 0;
  endtask

endclass
class child_driver extends apb_drv;
  `uvm_component_utils(child_driver)
  `COMP
  `uvm_register_cb(apb_drv,cb_driver)
  virtual intf vif;
  bit [7:0]data;
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    assert(uvm_config_db#(virtual intf)::get(this,"*","vif",vif));
  endfunction
  task run_phase(uvm_phase phase);
    wait(vif.prst==1);
    forever begin      
      seq_item_port.get_next_item(req);
      req.print();
      
      drive_crc(req);
      seq_item_port.item_done();
    end
  endtask
  //  task drive(apb_tx tx);
  //   @(posedge vif.pclk);
  //   vif.paddr  <= tx.paddr;
  //   vif.pwrite <= tx.pwrite; 
  //   vif.pstrb  <= tx.pstrb;
  //   vif.proct  <= tx.proct;
  //    if(tx.pwrite) begin
  //      vif.pwdata <= tx.pwdata; end 
  //    else vif.pwdata<=0; // set early even for reads (safe default)
  //   vif.psel   <= 1;
  //   vif.pen    <= 0;

  //   @(posedge vif.pclk);
  //   vif.pen    <= 1;

  //   wait(vif.pready == 1);
  //   tx.pready  = vif.pready;
  //   //tx.pslvr   = vif.pslvr;

  //   if (!tx.pwrite)
  //     tx.prdata = vif.prdata;
  //    tx.pslvr   = vif.pslvr;

  //   @(posedge vif.pclk);
  //   vif.paddr   <= 0;
  //   vif.pwrite  <= 0;
  //   vif.pwdata  <= 0;
  //   vif.pstrb   <= 0;
  //   vif.psel    <= 0;
  //   vif.pen     <= 0;
  //   vif.proct   <= 0;
  // endtask
  //////crc
  task drive_crc(apb_tx tx);
    reg[31:0] data;
    @(posedge vif.pclk);
    vif.paddr  <= tx.paddr%32;
    vif.pwrite <= tx.pwrite;
    vif.pstrb  <= tx.pstrb;
    vif.proct  <= tx.proct;
    `uvm_do_callbacks(apb_drv,cb_driver,modify(req,vif));
    
    if(tx.pwrite) begin
      //vif.pwdata <= tx.pwdata;
      //@(posedge pclk);
      //paddr = paddr%32;
      //data=$urandom;
      //vif.pwdata<=tx.pwdata;

      for(int i=0;i<4;i++)begin
        if(tx.pstrb[i]==0)
          tx.pwdata[8*i+:8]=0; 
      end


      data= tx.pwdata[7:0]&tx.pwdata[15:8]&tx.pwdata[23:16];
      //vif.pwdata<=tx.pwdata;
      //       vif.pwdata= {data};
      tx.pwdata[31:24]=data;
      vif.pwdata<=tx.pwdata;
    end 
    else vif.pwdata<=0; // set early even for reads (safe default)
    vif.psel   <= 1;
    vif.pen    <= 0;

    @(posedge vif.pclk);
    vif.pen    <= 1;

    wait(vif.pready == 1);
    tx.pready  = vif.pready;
    tx.pslvr   = vif.pslvr;

    if (!tx.pwrite)
      tx.prdata = vif.prdata;
    //tx.pslvr   = vif.pslvr;

    @(posedge vif.pclk);
    vif.paddr   <= 0;
    vif.pwrite  <= 0;
    vif.pwdata  <= 0;
    vif.pstrb   <= 0;
    vif.psel    <= 0;
    vif.pen     <= 0;
    vif.proct   <= 0;
  endtask
endclass
  
  


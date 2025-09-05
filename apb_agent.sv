class apb_agent extends uvm_agent;
  `uvm_component_utils(apb_agent)
  `COMP
  apb_drv drv;
  //new_drv drv;
  apb_mon mon;
  apb_cov cov;
  apb_sqr sqr;
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    drv=apb_drv::type_id::create("drv",this);
    //drv=new_drv::type_id::create("drv",this);
    
    mon=apb_mon::type_id::create("mon",this);
    cov=apb_cov::type_id::create("cov",this);
    sqr=apb_sqr::type_id::create("sqr",this);
  endfunction
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    drv.seq_item_port.connect(sqr.seq_item_export);
    mon.ap_port.connect(cov.analysis_export);
  endfunction
  
endclass
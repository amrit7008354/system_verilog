class apb_env extends uvm_env;
  `uvm_component_utils(apb_env)
  `COMP
  apb_agent agt;
  apb_sbd sbd;
  vir_sqr sqr_v;
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    agt=apb_agent::type_id::create("agt",this);
    sbd=apb_sbd::type_id::create("sbd",this);
    sqr_v=vir_sqr::type_id::create("sqr_v",this);
  endfunction
  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    agt.mon.ap_port.connect(sbd.sbd_imp);
    sqr_v.rd1_sqr=agt.sqr;
    sqr_v.wr1_sqr=agt.sqr;
  endfunction
endclass

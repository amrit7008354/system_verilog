class apb_test extends uvm_test;
  `uvm_component_utils(apb_test)
  `COMP
  apb_env env;
  function void build_phase(uvm_phase phase);
    env=apb_env::type_id::create("env",this);
  endfunction

  function void end_of_elaboration_phase(uvm_phase phase);
    uvm_top.print_topology();
  endfunction
endclass
// TC 1
class wr_1_test extends apb_test;
  `uvm_component_utils(wr_1_test)
  `COMP
  task run_phase(uvm_phase phase);
    wr_1 wr;
    wr=wr_1::type_id::create("wr",this);
    phase.raise_objection(this);
    wr.start(env.agt.sqr);
    phase.drop_objection(this);
    phase.phase_done.set_drain_time(this,500);
  endtask
endclass

// TC 2
class wr_1_rd_test extends apb_test;
  `uvm_component_utils(wr_1_rd_test)
  `COMP
  task run_phase(uvm_phase phase);
    wr_1_rd wr_rd_1;
    wr_rd_1=wr_1_rd::type_id::create("wr_rd_1",this);
    phase.raise_objection(this);
    wr_rd_1.start(env.agt.sqr);
    phase.drop_objection(this);
    phase.phase_done.set_drain_time(this,500);
  endtask
endclass


// TC 3
class nwr_nrd_test extends apb_test;
  `uvm_component_utils(nwr_nrd_test)
  `COMP
  task run_phase(uvm_phase phase);
    nwr_nrd_seq wr_rd_1;
    wr_rd_1=nwr_nrd_seq::type_id::create("wr_rd_1",this);
    phase.raise_objection(this);
    wr_rd_1.start(env.agt.sqr);
    phase.drop_objection(this);
    phase.phase_done.set_drain_time(this,500);
  endtask
endclass
//TC 4
class conc_nwr_nrd_test extends apb_test;
  `uvm_component_utils(conc_nwr_nrd_test)
  `COMP
  task run_phase(uvm_phase phase);
    conc_nwr_nrd_seq wr_rd_1;
    wr_rd_1=conc_nwr_nrd_seq::type_id::create("wr_rd_1",this);
    phase.raise_objection(this);
    wr_rd_1.start(env.agt.sqr);
    phase.drop_objection(this);
    phase.phase_done.set_drain_time(this,500);
  endtask
endclass
//TC 5
class high_strobe_test extends apb_test;
  `uvm_component_utils(high_strobe_test)
  `COMP
  task run_phase(uvm_phase phase);
    high_strobe high;
    high=high_strobe::type_id::create("high",this);
    phase.raise_objection(this);
    high.start(env.agt.sqr);
    phase.drop_objection(this);
    phase.phase_done.set_drain_time(this,500);
  endtask
endclass
//TC 6
class lower_strobe_test extends apb_test;
  `uvm_component_utils(lower_strobe_test)
  `COMP
  task run_phase(uvm_phase phase);
    lower_strobe lower;
    lower=lower_strobe::type_id::create("lower",this);
    phase.raise_objection(this);
    lower.start(env.agt.sqr);
    phase.drop_objection(this);
    phase.phase_done.set_drain_time(this,500);
  endtask
endclass
//TC 7
class slvrr_true_test extends apb_test;
  `uvm_component_utils(slvrr_true_test)
  `COMP
  task run_phase(uvm_phase phase);
    slvrr_true true;
    true=slvrr_true::type_id::create("true",this);
    phase.raise_objection(this);
    true.start(env.agt.sqr);
    phase.drop_objection(this);
    phase.phase_done.set_drain_time(this,500);
  endtask
endclass
//TC 8
class slvrr_false_test extends apb_test;
  `uvm_component_utils(slvrr_false_test)
  `COMP
  task run_phase(uvm_phase phase);
    slvrr_false false;
    false=slvrr_false::type_id::create("false",this);
    phase.raise_objection(this);
    false.start(env.agt.sqr);
    phase.drop_objection(this);
    phase.phase_done.set_drain_time(this,500);
  endtask
endclass
//TC 9
class crc_seq_test extends apb_test;
  `uvm_component_utils(crc_seq_test)
  `COMP
  task run_phase(uvm_phase phase);
    crc_seq crc;
    crc=crc_seq::type_id::create("crc",this);
    phase.raise_objection(this);
    crc.start(env.agt.sqr);
    phase.drop_objection(this);
    phase.phase_done.set_drain_time(this,500);
  endtask
endclass
//TC 10
class vir_seq_test extends apb_test;
  `uvm_component_utils(vir_seq_test)
  `COMP
  task run_phase(uvm_phase phase);
    vir_seq vir;
    vir=vir_seq::type_id::create("vir");
    phase.raise_objection(this);
    vir.start(env.sqr_v);
    phase.drop_objection(this);
    phase.phase_done.set_drain_time(this,500);
  endtask
endclass
//TC 11

class callback_test extends apb_test;
  `uvm_component_utils(callback_test)
  `COMP
  derived_drv d;

  function void build();
    d=derived_drv::type_id::create("d",this);
    uvm_callbacks#(apb_drv,derived_drv)::add(env.agt.drv,d);
  endfunction

  task run_phase(uvm_phase phase);
    vir_seq vir;
    vir=vir_seq::type_id::create("vir");
    phase.raise_objection(this);
    vir.start(env.sqr_v);
    phase.drop_objection(this);
    phase.phase_done.set_drain_time(this,500);
  endtask
endclass
//TC 12
class test_APB_inst_override_by_type extends apb_test; 
  `uvm_component_utils(test_APB_inst_override_by_type)
  uvm_factory factory=factory.get();
  `COMP 

  function void build();
    factory.set_inst_override_by_name("apb_drv","child_driver","env.agt.drv");
  endfunction

  task run_phase(uvm_phase phase);
    conc_nwr_nrd_seq wr_rd_1;
    wr_rd_1=conc_nwr_nrd_seq::type_id::create("wr_rd_1",this);
    phase.raise_objection(this);
    wr_rd_1.start(env.agt.sqr);
    phase.drop_objection(this);
    phase.phase_done.set_drain_time(this,500);
  endtask
endclass
//TC 13
class default_test extends apb_test; 
  `uvm_component_utils(default_test)
  uvm_factory factory=factory.get();
  `COMP 

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    uvm_config_db #(uvm_object_wrapper)::set(this,"env.agt.sqr.run_phase","default_sequence",conc_nwr_nrd_seq::get_type());
  endfunction

  task run_phase(uvm_phase phase);
    conc_nwr_nrd_seq wr_rd_1;
    wr_rd_1=conc_nwr_nrd_seq::type_id::create("wr_rd_1",this);
    phase.raise_objection(this);
    wr_rd_1.start(env.agt.sqr);
    phase.drop_objection(this);
    phase.phase_done.set_drain_time(this,500);
  endtask
endclass




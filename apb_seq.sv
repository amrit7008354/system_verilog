class apb_seq extends uvm_sequence#(apb_tx);
  `uvm_object_utils(apb_seq)
  `OBJ
endclass 
//s1
class wr_1 extends apb_seq;
  `uvm_object_utils(wr_1)
  `OBJ
  task body();
    //     apb_tx tx,txQ[$];
    `uvm_do_with(req,{
      req.pwrite==1;
      req.paddr inside {32'h0000_0003};
      req.pstrb inside {1100,0011};
      req.proct inside {0};})


  endtask
endclass
//s2
class wr_1_rd extends apb_seq;
  `uvm_object_utils(wr_1_rd)
  `OBJ
  task body();
    apb_tx tx,txQ[$];
    `uvm_do_with(req,{
      req.pwrite==1;
      req.paddr inside {32'h0000_0003};
      req.pstrb inside {1100,0011};
      req.proct inside {0};})

    txQ.push_back(req);
    tx=txQ.pop_front();

    `uvm_do_with(req,{
      req.pwrite==0;
      req.paddr==tx.paddr;
      req.pstrb==tx.pstrb;
      req.proct==tx.proct;
      req.pwdata==tx.pwdata;})

  endtask
endclass

// s3
class nwr_nrd_seq extends apb_seq;
  `uvm_object_utils(nwr_nrd_seq)
  `OBJ
  task body();
    apb_tx tx,txQ[$];
    for(int i=0;i<5;i++)begin
      `uvm_do_with(req,{
        req.pwrite==1;
        req.paddr ==4*i;
        req.pstrb ==4'b1111;
        req.proct inside {0};})

      txQ.push_back(req);
    end
    repeat(5)begin
      tx=txQ.pop_front();
      `uvm_do_with(req,{
        req.pwrite==0;
        req.paddr==tx.paddr;
        req.pstrb==tx.pstrb;
        req.proct==tx.proct;
        req.pwdata==tx.pwdata;})
    end
  endtask
endclass


// s4
class conc_nwr_nrd_seq extends apb_seq;
  `uvm_object_utils(conc_nwr_nrd_seq)
  `OBJ
  task body();
    apb_tx tx,txQ[$];
    for(int i=0;i<5;i++)begin
      `uvm_do_with(req,{
        req.pwrite==1;
        req.paddr ==4*i;
        req.pstrb ==4'b1111;
        req.proct inside {0};})

      txQ.push_back(req);
      tx=txQ.pop_front();
      `uvm_do_with(req,{
        req.pwrite==0;
        req.paddr==tx.paddr;
        req.pstrb==tx.pstrb;
        req.proct==tx.proct;
        req.pwdata==tx.pwdata;})
    end
  endtask
endclass
//S 5  
class high_strobe extends apb_seq;
  `uvm_object_utils(high_strobe)
  `OBJ
  task body();
    apb_tx tx,txq[$];
    `uvm_do_with(req,{
      req.pwrite==1;
      req.paddr inside {32'h0000_0003};
      req.pstrb==4'b1100;
      req.proct==0;})
    txq.push_back(req);
    tx=txq.pop_front();
    `uvm_do_with(req,{
      req.pwrite==0;
      req.paddr==tx.paddr;
      req.pstrb==tx.pstrb;
      req.proct==tx.proct;
      req.pwdata==tx.pwdata;})
  endtask                        
endclass
//SC 6
class lower_strobe extends apb_seq;
  `uvm_object_utils(lower_strobe)
  `OBJ
  task body();
    apb_tx tx,txq[$];
    `uvm_do_with(req,{
      req.pwrite==1;
      req.paddr inside {32'h0000_0003};
      req.pstrb==4'b0011;
      req.proct==0;})
    txq.push_back(req);
    tx=txq.pop_front();
    `uvm_do_with(req,{
      req.pwrite==0;
      req.paddr==tx.paddr;
      req.pstrb==tx.pstrb;
      req.proct==tx.proct;
      req.pwdata==tx.pwdata;})
  endtask                        
endclass
//S 7
class slvrr_true extends apb_seq;
  `uvm_object_utils(slvrr_true)
  `OBJ
  task body();
    apb_tx tx,txq[$];
    `uvm_do_with(req,{
      req.pwrite==1;
      req.paddr inside {32'h0000_0008};
      req.pstrb==4'b1111;
      req.proct==3'b100;})
    txq.push_back(req);
    tx=txq.pop_front();
    `uvm_do_with(req,{
      req.pwrite==0;
      req.paddr==tx.paddr;
      req.pstrb==tx.pstrb;
      req.proct==tx.proct;
      req.pwdata==tx.pwdata;})
  endtask                        
endclass
//s8 
class slvrr_false extends apb_seq;
  `uvm_object_utils(slvrr_false)
  `OBJ
  task body();
    apb_tx tx,txq[$];
    `uvm_do_with(req,{
      req.pwrite==1;
      req.paddr inside {32'h0000_0008};
      req.pstrb==4'b1111;
      req.proct==3'b010;})
    txq.push_back(req);
    tx=txq.pop_front();
    `uvm_do_with(req,{
      req.pwrite==0;
      req.paddr==tx.paddr;
      req.pstrb==tx.pstrb;
      req.proct==tx.proct;
      req.pwdata==tx.pwdata;})
  endtask                        
endclass
//S 9
class crc_seq extends apb_seq;
  `uvm_object_utils(crc_seq)
  `OBJ
  task body();
    apb_tx txq[$],tx;
    `uvm_do_with(req,{
      req.pwrite==1;
       req.paddr==req.paddr%32;
      req.pstrb==4'b0011;
      req.proct==0;})
    txq.push_back(req);
    tx=txq.pop_front();
    `uvm_do_with(req,{
      req.pwrite==0;
      req.paddr==tx.paddr;
      req.pstrb==tx.pstrb;
      req.proct==tx.proct;
      req.pwdata==tx.pwdata;})
  endtask
endclass
// s10
  class vir_1wr_seq extends apb_seq;
    `uvm_object_utils(vir_1wr_seq)
    `OBJ
    task body();
      `uvm_do_with(req,{
        req.paddr=={32'h0000_0008};
        req.pwrite==1;
        req.pstrb==4'b1100;
      })
    endtask
endclass
  class vir_1rd_seq extends apb_seq;
    `uvm_object_utils(vir_1rd_seq)
    `OBJ
    task body();
      `uvm_do_with(req,{
        req.paddr=={32'h0000_0008};
        req.pwrite==0;
        req.pwdata==0;
        req.pstrb==4'b1100;
      })
    endtask
  endclass
class apb_sbd extends uvm_scoreboard;
  `uvm_component_utils(apb_sbd)
  uvm_analysis_imp #(apb_tx,apb_sbd)sbd_imp;
  apb_tx tx,tx_t,txq[$];
  bit [31:0]actual_data; bit [31:0]expected_data;
  apb_tx temp_data;
  bit [7:0]tdata;
  int match ,mismatch;
  bit [31:0] mem [$];
  `COMP

  function void build_phase(uvm_phase phase);   
    sbd_imp=new("sbd_imp",this);
  endfunction
  task run_phase(uvm_phase phase);
    forever begin
      wait(txq.size>0)
      //       temp_data=txq.pop_front();
      tx=txq.pop_front();

      if(tx.pwrite)begin
        //         for(int i=0;i<32;i++)begin
        //           mem[i]=tx.pwdata
        mem.push_back(tx.pwdata);
        //           expected_data=mem[i];
      end
      else begin
        expected_data=mem.pop_front();
        actual_data[23:0]=tx.prdata[23:0];
        tdata = tx.prdata[7:0]^tx.prdata[15:8]^tx.prdata[23:16];
        //vif.pwdata<=tx.pwdata;
        //       vif.pwdata= {data};
        actual_data[31:24]=tdata;

        //actual_data=tx.prdata;
        $display("ex=%h ac=%h",expected_data,actual_data);
        if(actual_data==expected_data)
          match++;
        else
          mismatch++;
      end
    end
  endtask

  function void report_phase(uvm_phase phase);
    if(match>0 && mismatch==0)
      $display("passed");
    else
      $display("failed");
  endfunction



  function void write(apb_tx t);
    //     $cast(tx,t);
    $display("scorboard$$$$$$$$$$$$$$$$$$$$$$$$$$$$");

    t.print();
    txq.push_back(t);
  endfunction  
endclass
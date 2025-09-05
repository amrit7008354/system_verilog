
module apb (input pclk,
            input prst,
            input  [31:0]paddr,
            input   psel,
            input    pen,
            input    pwrite,
            input   [3:0]pstrb,
            output reg pslvr,
            input [2:0]proct,
            input [31:0]pwdata,
            output reg pready,
            output reg [31:0]prdata);

  parameter IDLE= 3'b001;
  parameter SETUP= 3'b010;
  parameter ACCESS= 3'b100;
  parameter DEPTH= 32;

  reg [2:0]state;
  reg [31:0] mem [DEPTH-1:0];  
  always@(posedge pclk)begin
    if(!prst) begin
      pready= 0;
      prdata=0;
      pslvr=0;
      state<= IDLE;
      for(int i=0;i<DEPTH;i++)
        mem[i]<=0;
    end else begin
      case(state)
        IDLE:begin
          if(psel==0 && pen==0)
            state<=IDLE;
          else
            pready=0;
          if(psel && !pen)
            state<= SETUP;
        end
        SETUP:begin
          //           if(psel==1 && pen==0)
          //             state<=SETUP;
          //           else            
          //           if(psel==1 && pen==1)
          state<=ACCESS;
            pready=0;

        end
        ACCESS:begin
          if(pen==1)begin
            pready = 1;
            if (pwrite) begin
              
              //protected
              if((paddr>=32'h0000_0000&& paddr<32'h0000_0016)) begin
                case(proct)
                  3'b000: if(paddr<32'h0000_0004) begin
                    $display("data seq nor");
                    $display(paddr);
                  end
                  else
                    pslvr = 1; 
                  //$display("slave error");
                  3'b100:if (paddr>=32'h0000_0004&&paddr<32'h0000_0008) begin
                    $display("data seq prev");
                    $display(paddr);
                  end
                  else
                    pslvr = 1;
                  //$display("slave error");
                  3'b010:if (paddr >= 32'h0000_0008 && paddr<32'h0000_0012)
                    $display("data inseq nor");
                  else
                    pslvr = 1;
                  //$display("slave error");
                  3'b110:if (paddr>=32'h0000_0012 && paddr<32'h0000_0016)
                    $display("data inseq prev");
                  else
                    pslvr = 1;
                  //$display("slave error");
                  default:begin
                    pslvr = 1;
                    //$display("slave error");
                  end
                endcase
              end //case above if
              else if((paddr>=32'h0000_0016 &&paddr<32'h0000_0032)) begin
                case(proct)
                  3'b001:if(paddr<32'h0000_0020)
                    $display("inst seq nor");
                  else if (paddr < 32'h0000_0024)
                    $display("inst seq prev");
                  else
                    pslvr = 1;
                  //$display("slave error");
                  3'b011:if (paddr >= 32'h0000_0024 && paddr < 32'h0000_0028)
                    $display("inst inseq nor");
                  else
                    pslvr = 1;
                  //$display("slave error");
                  3'b111:if (paddr >= 32'h0000_0028 && paddr < 32'h0000_0032)
                    $display("inst inseq prev");
                  else
                    pslvr = 1;
                  //$display("slave error");
                  default:begin
                    pslvr = 1;
                    $display("slave error");
                  end
                endcase
              end  //else if 
              else begin
                pslvr = 1;
                $display("slave error: address out of range");
              end //else
              
              
              
              for(int i=0;i<4;i++)begin
                if(pstrb[i])
                  mem[paddr+i]= pwdata[8*i+:8]; 
              end 
              
            end
            else begin
              for(int i=0;i<4;i++)begin
                prdata[8*i+:8]= mem[paddr+i]; 
              end
            end
          end
          if(psel==1 && pen==1)
            state=SETUP; 
          else if(psel==0&&pen)
            begin
              state<=IDLE;
            end
          else state<=ACCESS;
        end
        default:state= IDLE;
      endcase
    end
  end
endmodule








  parameter IDLE= 3'b001;
  parameter SETUP= 3'b010;
  parameter ACCESS= 3'b100;
  parameter DEPTH= 32;



`define COMP\
 function new(string name="",uvm_component parent);\
  super.new(name,parent);\
 endfunction
`define OBJ\
 function new(string name="");\
  super.new(name);\
 endfunction
module ralu(
    input logic clk,
    input logic [3:0] opcode,
    input logic [3:0] addr_operand0, //adresele de citire 
    input logic [3:0] addr_operand1,
    input logic [15:0] instr_value, //valoarea 
    input logic [3:0] addr_result,
    input logic [15:0] data_mem_data_read,
    input logic w_en,
    output logic [15:0] operand0,
    output logic [15:0] operand1,
    output logic [15:0] result,
    output logic zero_flag
    );
    
logic [15:0] register_file_X_operand1;

Register_file RG(
   .clk(clk),
   .addr_operand0(addr_operand0),
   .addr_operand1(addr_operand1),
   .w_en(w_en),
   .addr_result(addr_result),
   .data_write(result),
   .operand0(operand0),
   .operand1(register_file_X_operand1)
    );

MUX MUX0(
    .in0(0), //pot pune orice
    .in1(register_file_X_operand1),
    .in2(register_file_X_operand1),
    .in3(register_file_X_operand1),
    .in4(register_file_X_operand1),
    .in5(0),                                         
    .in6(register_file_X_operand1),
    .in7(register_file_X_operand1),
    .in8(register_file_X_operand1),
    .in9(0),// orice
    .in10(instr_value),
    .in11(instr_value),
    .in12(instr_value),
    .in13(register_file_X_operand1),
    .in14(data_mem_data_read),
    .in15(0),
    .sel(opcode),
    .out(operand1)
    );
    
logic alu_zeroXzero;// din ALU iese zero

 ALU Alu0(
    .opcode(opcode),
    .operand0(operand0),
    .operand1(operand1),
    .result(result),
    .zero(alu_zeroXzero)
    );  

Reg_zero_flag Rez(
    .clock(clk),
    .in(alu_zeroXzero),
    .out(zero_flag)
    );
    
    endmodule
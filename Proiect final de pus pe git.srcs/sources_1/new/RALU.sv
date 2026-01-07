module RALU(
input logic clock,
input logic [3:0] opcode, 
input logic [3:0] addr_operand0, 
input logic [3:0] addr_operand1,
input logic w_en, 
input logic [3:0] addr_result, 
input logic [15:0] data_mem_data_read, //data_read din memoria de date
input logic [15:0] instr_value,
output logic [15:0] operand0, 
output logic [15:0] result, 
output logic zero_flag, 
output logic [15:0] operand1
    );
    logic [15:0] register_file0_X_operand1;
    logic alu0_X_zero;
    
    REGISTER_FILE register_file0(
    .clock(clock),
    .addr_operand0(addr_operand0),
    .addr_operand1(addr_operand1), 
    .w_en(w_en),
    .addr_result(addr_result),
    .data_write(result),
    .operand0(operand0),
    .operand1(register_file0_X_operand1)  
    );
    
    MUX mux0(
    .in0(0), //nu va fi folosit mai departe, putem pune orice
    .in1(register_file0_X_operand1),
    .in2(register_file0_X_operand1),
    .in3(register_file0_X_operand1), 
    .in4(register_file0_X_operand1),
    .in5(0),
    .in6(register_file0_X_operand1), 
    .in7(register_file0_X_operand1),
    .in8(register_file0_X_operand1),
    .in9(0), 
    .in10(instr_value),
    .in11(instr_value),
    .in12(instr_value), 
    .in13(register_file0_X_operand1),
    .in14(data_mem_data_read),
    .in15(0),
    .sel(opcode), 
    .out(operand1)
    );
    
    ALU alu0(
    .opcode(opcode),
    .operand0(operand0),
    .operand1(operand1),
    .result(result), 
    .zero(alu0_X_zero)
    );
    
    REG_ZERO_FLAG reg_zero_flag0(
    .clock(clock),
    .in(alu0_X_zero),
    .out(zero_flag)  
    );
    
endmodule

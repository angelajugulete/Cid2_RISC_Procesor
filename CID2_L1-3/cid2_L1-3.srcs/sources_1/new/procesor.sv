
module procesor(
    input logic [31:0]instr_mem_data_read,  // Instruc?iunea de 32b citit? din Memoria de Instruc?iuni
    input logic [15:0]data_mem_data_read,   // Datele de 16b citite din Memoria de Date
    input logic clock,                      // Semnalul global de ceas
    input logic reset,                      // Semnalul global de reset
    output logic [15:0]data_mem_addr_read,  // Adresa de citire a Memoriei de Date (trimis? din RALU Operand 0)
    output logic [15:0]data_mem_addr_write, // Adresa de scriere a Memoriei de Date (trimis? din RALU Operand 1)
    output logic [15:0]data_mem_data_write, // Datele de scris în Memoria de Date (trimise din RALU Result)
    output logic [7:0]instr_mem_addr_read,  // Adresa de 8b citit? din PC (adresa instruc?iunii curente)
    output logic data_mem_w_en              // Write Enable pentru Memoria de Date (din Control Block)
    );

    logic ralu_zero_flag;                   // Zero Flag-ul sincronizat (ie?ire din RALU, intrare în Control Block)
    logic control_block_we;                 // Write Enable pentru Register File (din Control Block)
    logic control_block_pc_en;              // Enable pentru Program Counter (din Control Block)
    logic control_block_do_jump;            // Semnalul de salt pentru Program Counter (din Control Block)
   
    ralu ralu0(
    .clk(clock),
    .opcode(instr_mem_data_read [31:28]),
    .addr_operand0(instr_mem_data_read [23:20]),
    .addr_operand1(instr_mem_data_read [19:16]),
    .instr_value(instr_mem_data_read [15:0]),
    .addr_result(instr_mem_data_read[27:24]),
    .data_mem_data_read(data_mem_data_read),
    .w_en(control_block_we),
    .operand0(data_mem_addr_read),
    .operand1(data_mem_addr_write),
    .result(data_mem_data_write),
    .zero_flag(ralu_zero_flag)
    );
    
   control_block control_block0(

.opcode(instr_mem_data_read [31:28]),
.zero_flag(ralu_zero_flag),
.ralu_w_en(control_block_we),
.pc_en(control_block_pc_en),
.do_jump(control_block_do_jump),
.data_mem_w_en(data_mem_w_en)
    );
    
    
     PC PC0(             
.clk(clock),      
.reset(reset),     
.en(control_block_pc_en),        
.do_jump(control_block_do_jump),   
.jump_value(data_mem_data_write[7:0]),
.pc(instr_mem_addr_read[7:0])  

        );                 
endmodule
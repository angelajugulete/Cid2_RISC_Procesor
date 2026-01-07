module procesorAPB(
    input logic clock,
    input logic reset,
    
    //conexiuni cu memoria de instructiuni
    input logic [31:0] instr_mem_data_read,
    output logic [7:0] instr_mem_addr_read,
    
    //conexiuni APB (semnalele din APB efectiv)
    output logic pclk, 
    output logic preset,
    output logic [9:0] paddr,
    output logic psel, 
    output logic penable, 
    output logic pwrite, 
    output logic [15:0] pwdata, 
    input logic [15:0] prdata, 
    input logic pready 
    );
    
    //instantiem din nou control_bloc, ralu, pc si de data asta si APB Master 
    logic control_block0_X_pc_en, control_block0_X_do_jump, ralu0_X_zero_flag, control_block0_X_ralu_w_en;
    logic APB_Master_block_pc, data_mem_w_en;
    logic [15:0] data_mem_data_read, data_mem_addr_read, data_mem_data_write, data_mem_addr_write;
    
    RALU ralu1(
    .clock(clock),
    .opcode(instr_mem_data_read[31:28]), 
    .addr_operand0(instr_mem_data_read[23:20]), 
    .addr_operand1(instr_mem_data_read[19:16]),
    .w_en(control_block0_X_ralu_w_en), 
    .addr_result(instr_mem_data_read[27:24]), 
    .data_mem_data_read(data_mem_data_read), //data_read de la outputul APB
    .instr_value(instr_mem_data_read[15:0]),
    .operand0(data_mem_addr_read), 
    .result(data_mem_data_write), //nu mai exista pe interfata, trebuie trecut intai prin APB_Master => declaram ca fir intern
    .zero_flag(ralu0_X_zero_flag), 
    .operand1(data_mem_addr_write)
    );
    
    control_block control_block1(
    .opcode(instr_mem_data_read[31:28]), 
    .zero_flag(ralu0_X_zero_flag), 
    .ralu_w_en(control_block0_X_ralu_w_en), 
    .pc_en(control_block0_X_pc_en), 
    .do_jump(control_block0_X_do_jump), 
    .data_mem_w_en(data_mem_w_en) //semnalul data_mem_wr_en nu mai exista pe interfata, se va conecta la APB la wr_transfer
    );
    
    PC pc1(
    .clock(clock), 
    .reset(reset), 
    .en(control_block0_X_pc_en & (~APB_Master_block_pc)), //APB_Master introduce o conditie suplimentara de blocare a numaratorului de program
    .do_jump(control_block0_X_do_jump), 
    .jump_value(data_mem_data_write[7:0]),
    .pc(instr_mem_addr_read)
    );
    
    APB_Master APB_Master1( //APB trebuie sa comunice cu procesorul, ingterfata cu procesorul
    .clock(clock), 
    .reset(reset), 
    .data_mem_addr_read(data_mem_addr_read), 
    .data_mem_addr_write(data_mem_addr_write),
    .data_mem_data_write(data_mem_data_write),
    .data_mem_data_read(data_mem_data_read), 
    .block_pc(APB_Master_block_pc), 
    .wr_transfer(data_mem_w_en), 
    .rd_transfer(instr_mem_data_read[31:28] == 14), //facem un comparator intre opcode-ul instructiunii de LOAD=READ FROM MEM cu opcode-ul primit din memoria de instructiuni
    // APB efectiv
    .pclk(pclk), //output pentru ca le trimite
    .preset(preset),
    .paddr(paddr),
    .psel(psel), 
    .penable(penable), 
    .pwrite(pwrite), 
    .pwdata(pwdata),
    .prdata(prdata),
    .pready(pready) //am obntinut un procesor cu capacitatea de a comunica prin APB
    );
    
endmodule

module basic_computer(
    input logic clock,
    input logic reset 
    );
    
    logic [15:0] processor0_X_data_mem_addr_read;
    logic [15:0] processor0_X_data_mem_addr_write;
    logic [15:0] processor0_X_data_mem_data_write;
    logic [7:0] processor0_X_instr_mem_addr_read;
    logic processor0_X_data_mem_w_en;
    logic [31:0] instr_mem0_X_data_read;
    logic [15:0] data_mem0_X_data_read;
    
    instr_mem instr_mem0(
    .addr_read(processor0_X_instr_mem_addr_read),
    .data_read(instr_mem0_X_data_read)
    );
    
    processor processor0(
    .clock(clock), 
    .reset(reset),
    .instr_mem_data_read(instr_mem0_X_data_read),
    .data_mem_data_read(data_mem0_X_data_read), 
    .data_mem_addr_read(processor0_X_data_mem_addr_read), 
    .data_mem_addr_write(processor0_X_data_mem_addr_write),
    .data_mem_data_write(processor0_X_data_mem_data_write),
    .instr_mem_addr_read(processor0_X_instr_mem_addr_read),
    .data_mem_w_en(processor0_X_data_mem_w_en)
    );
    
    data_mem data_mem0(
    .clock(clock), 
    .addr_read(processor0_X_data_mem_addr_read),
    .addr_write(processor0_X_data_mem_addr_write),
    .data_write(processor0_X_data_mem_data_write),
    .w_en(processor0_X_data_mem_w_en),
    .data_read(data_mem0_X_data_read)
    );
endmodule

/*
//17nov2025
module computer_APB(
    input logic clock,
    input logic reset
    );
    
    logic [7:0] instr_mem_addr_read;
    logic [31:0] instr_mem_data_read;
    
    logic pclk;
    logic [9:0] paddr;
    logic psel; 
    logic penable; 
    logic pwrite;
    logic [15:0] pwdata; //output din master catre periferic
    logic [15:0] prdata; //read data e input pentru master
    logic pready; //
    
    procesorAPB procesorAPB_0(
    .clock(clock),
    .reset(reset),
    
    //conexiuni cu memoria de instructiuni
    .instr_mem_data_read(instr_mem_data_read),
    .instr_mem_addr_read(instr_mem_addr_read),
    
    //conexiuni APB (semnalele din APB efectiv)
    .pclk(pclk), 
    .preset(),
    .paddr(paddr),
    .psel(psel), 
    .penable(penable), 
    .pwrite(pwrite), 
    .pwdata(pwdata), 
    .prdata(prdata), 
    .pready(pready) 
    );
    
    data_mem_APB_Slave data_mem_APB_Slave_0(
    //conexiuni APB (memoria fiind Slave, inputul devine output si outputul devine input)
    .pclk(pclk), 
    .paddr(paddr),
    .psel(psel), 
    .penable(penable), 
    .pwrite(pwrite), 
    .pwdata(pwdata), 
    .prdata(prdata), 
    .pready(pready) 
    );
    
    instr_mem instr_mem_0(
    .addr_read(instr_mem_addr_read),
    .data_read(instr_mem_data_read)
    );
endmodule
*/
module computer_APB(
    input logic clock,
    input logic reset
);
    // Linii magistrala interna procesor
    logic [7:0] instr_addr;
    logic [31:0] instr_data;
    logic [15:0] d_addr_r, d_addr_w, d_data_w, d_data_r;
    logic wr_tr, rd_tr, b_pc;

    // Linii magistrala APB
    logic pclk, preset, psel, penable, pwrite, pready_mux;
    logic [9:0] paddr;
    logic [15:0] pwdata, prdata_mux;
    logic [1:0] p_sel_bits;

    // Linii Slaves
    logic [15:0] prdata_mem, prdata_pwm, prdata_btn, prdata_mean;
    logic pready_mem, pready_pwm, pready_btn, pready_mean;

    // 1. Instantiere PROCESSOR (Numele din Vivado: processor)
    processor processor0 (
        .clock(clock),
        .reset(reset | b_pc), // b_pc vine din Master
        .instr_mem_data_read(instr_data),
        .data_mem_data_read(d_data_r),
        .data_mem_addr_read(d_addr_r),
        .data_mem_addr_write(d_addr_w),
        .data_mem_data_write(d_data_w),
        .instr_mem_addr_read(instr_addr),
        .data_mem_w_en(wr_tr)
    );
    assign rd_tr = (instr_data[31:28] == 4'd14); // Detectie LOAD

    // 2. Instantiere APB_Master
    APB_Master APB_Master1 (
        .clock(clock), .reset(reset),
        .data_mem_addr_read(d_addr_r), .data_mem_addr_write(d_addr_w), .data_mem_data_write(d_data_w),
        .data_mem_data_read(d_data_r), .block_pc(b_pc),
        .wr_transfer(wr_tr), .rd_transfer(rd_tr),
        .pclk(pclk), .preset(preset), .paddr(paddr), .psel(psel), .penable(penable),
        .pwrite(pwrite), .pwdata(pwdata), .prdata(prdata_mux), .pready(pready_mux),
        .periferal_select(p_sel_bits)
    );

    // 3. Instantiere Slaves (Perifericele tale)
    data_mem_APB_Slave data_mem_APB_Slave_0 (
        .pclk(pclk), .paddr(paddr), .psel(psel && (p_sel_bits == 0)), 
        .penable(penable), .pwrite(pwrite), .pwdata(pwdata), 
        .prdata(prdata_mem), .pready(pready_mem)
    );

    PWM_APB PWM_APB_0 (
        .pclk(pclk), .preset(preset), .paddr(paddr), .psel(psel && (p_sel_bits == 2)),
        .penable(penable), .pwrite(pwrite), .pwdata(pwdata),
        .prdata(prdata_pwm), .pready(pready_pwm), .pwm_out()
    );

    MEAN_APB MEAN_APB_0 (
        .pclk(pclk), .preset(preset), .paddr(paddr), .psel(psel && (p_sel_bits == 3)),
        .penable(penable), .pwrite(pwrite), .pwdata(pwdata),
        .prdata(prdata_mean), .pready(pready_mean)
    );

    instr_mem instr_mem_0 (
        .addr_read(instr_addr),
        .data_read(instr_data)
    );

    // MUX pentru raspunsurile Slaves catre Master
    always_comb begin
        case(p_sel_bits)
            2'b00: begin prdata_mux = prdata_mem;  pready_mux = pready_mem;  end
            2'b10: begin prdata_mux = prdata_pwm;  pready_mux = pready_pwm;  end
            2'b11: begin prdata_mux = prdata_mean; pready_mux = pready_mean; end
            default: begin prdata_mux = 0; pready_mux = 1; end
        endcase
    end
endmodule
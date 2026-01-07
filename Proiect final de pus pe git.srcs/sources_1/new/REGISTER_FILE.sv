module REGISTER_FILE(
    input logic clock,
    input logic [3:0] addr_operand0,
    input logic [3:0] addr_operand1, 
    input logic w_en,
    input logic [3:0] addr_result,
    input logic [15:0] data_write,
    output logic [15:0] operand0,
    output logic [15:0] operand1  
    );
    
    logic [15:0] registre [0:2**4-1]; //latimea de biti, dupa indexarea registrilor din file
    always_ff@(posedge clock) begin //scrierea e mereu sincrona, citirea o vomface asincrona
        if(w_en==1) registre[addr_result]<=data_write;
    end
    
    assign operand0=registre[addr_operand0];
    always_comb begin 
    operand1=registre[addr_operand1];
    end  
endmodule

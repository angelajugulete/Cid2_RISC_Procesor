module Register_file(
    input logic clk,
    input logic [3:0] addr_operand0,
    input logic [3:0] addr_operand1,
    input logic w_en,
    input logic [3:0] addr_result,
    input logic [15:0] data_write,
    output logic [15:0] operand0,
    output logic [15:0] operand1
    );
//declar R
logic[15:0]registre[0:2**4-1];//adrese 4b -> 16 registre(locatii) de 16b(date)

always_ff@(posedge clk) begin //scrierea e mereu sincrona, citirea o vom face asincrona
    if(w_en==1) 
        registre[addr_result]<=data_write;
end

always_comb begin
    operand0 = registre[addr_operand0];
    operand1 = registre[addr_operand1];
end
endmodule


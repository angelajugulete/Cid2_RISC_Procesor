
module data_mem(
input logic clk,
input logic [15:0] addr_read,
input logic [15:0] addr_write,
input logic [15:0] data_write,
input logic w_en,
output logic [15:0] data_read
    );
    
    logic [15:0] mem[0:2**16-1]; //addresa e pe 16b -> 2^16 locatii
    
    always_ff@(posedge clk) //cu clk
    begin
        if(w_en)    mem[addr_write] <= data_write; //scrierea
    end
    
    assign data_read = mem[addr_read]; //citirea
    
endmodule

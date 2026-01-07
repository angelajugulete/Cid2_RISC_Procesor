module data_mem_APB_Slave(
    //conexiuni APB (memoria fiind Slave, inputul devine output si outputul devine input)
    input logic pclk, 
    //excludem reset pentru ca citire asincrona, nu are buffer de la iesire care sa se curete
    input logic [9:0] paddr,
    input logic psel, 
    input logic penable, 
    input logic pwrite, 
    input logic [15:0] pwdata, 
    output logic [15:0] prdata, 
    output logic pready 
    );
    
    logic [15:0] mem [0:2**10-1]; //adresa este acum pe 10 biti, indecsii se modifica fata de data_mem
    
    always_ff@(posedge pclk) begin
        if(pwrite & psel & penable & pready) mem[paddr]=pwdata;
    end
    
    assign pready=1; //facem perifericul mereu pregatit sa primeasca transfer
    
    //citire asicrona din memorie
    assign prdata = (~pwrite & psel & penable & pready) ? mem[paddr] : 0;
endmodule

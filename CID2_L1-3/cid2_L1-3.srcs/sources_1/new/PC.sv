//PROGRAM COUNTER
module PC(
input logic clk,
input logic reset, 
input logic en,
input logic do_jump,
input logic [7:0] jump_value,// Noua adres? de salt (din instruc?iune)
output logic [7:0] pc

    );
// Toate modific?rile la 'pc' se întâmpl? la flancul pozitiv al ceasului (posedge clk)    
    always_ff@(posedge clk) begin
    if(reset) //!=0
        pc <= 0;
    else 
        if(en)
            if(do_jump) pc <= jump_value;  // Dac? e salt, încarc? noua adres? de 8 bi?i
                else pc <= pc + 1;        // Dac? nu e salt, incrementeaz? adresa (PC = PC + 1)
                 
                else pc <= pc;            // Dac? 'en' este 0 (ex. la HALT), PC men?ine valoarea curent?
    end
endmodule

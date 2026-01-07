module MEAN_APB(
    input logic pclk,
    input logic preset,
    input logic [9:0] paddr,
    input logic psel,
    input logic penable,
    input logic pwrite,
    input logic [15:0] pwdata,
    output logic [15:0] prdata,
    output logic pready
);

    // Registrele cerute de specificatii 
    logic [15:0] data_a, data_b, data_c, data_d, result;
    logic [1:0] configure; // Bit[0]: Start, Bit[1]: Done 
    
    // Registru pentru acumularea sumei (18 bi?i pentru a evita dep??irea) 
    logic [17:0] sum;
    logic [2:0] state; // State machine pentru adunarea secven?iala

    // Logica de scriere registre (Interfata APB)
    always_ff @(posedge pclk) begin
        if (preset) begin
            data_a <= 0; data_b <= 0; data_c <= 0; data_d <= 0;
            configure <= 0;
            result <= 0;
        end else begin
            if (psel && pwrite && penable && pready) begin
                case (paddr)
                    10'd0: begin 
                        configure[0] <= pwdata[0]; 
                        configure[1] <= 1'b0; // Resetarea automata a bitului de Done 
                    end
                    10'd1: data_a <= pwdata;
                    10'd2: data_b <= pwdata;
                    10'd3: data_c <= pwdata;
                    10'd4: data_d <= pwdata;
                endcase
            end
            
            // Actualizarea registrelor de catre hardware (HW) 
            if (state == 3'd5) begin
                configure[0] <= 1'b0; // Resetare Start
                configure[1] <= 1'b1; // Setare Done
                result <= sum[17:2];  // Impartirea la 4 (shift right 2) 
            end
        end
    end

    // Automatul de calcul (Single Adder - Secvential) 
    always_ff @(posedge pclk) begin
        if (preset) begin
            state <= 0;
            sum <= 0;
        end else begin
            case (state)
                3'd0: if (configure[0]) state <= 3'd1; // Incepe calculul 
                3'd1: begin sum <= data_a; state <= 3'd2; end
                3'd2: begin sum <= sum + data_b; state <= 3'd3; end
                3'd3: begin sum <= sum + data_c; state <= 3'd4; end
                3'd4: begin sum <= sum + data_d; state <= 3'd5; end
                3'd5: begin state <= 3'd0; end //aici termin de calc
            endcase
        end
    end

    // Logica semnalelor de iesire 
    assign pready = (state == 3'd0); // 0 in timpul calculului, 1 in rest 

    always_comb begin
        if (psel && penable && !pwrite) begin
            case (paddr)
                10'd0: prdata = {14'b0, configure};
                10'd1: prdata = data_a;
                10'd2: prdata = data_b;
                10'd3: prdata = data_c;
                10'd4: prdata = data_d;
                10'd5: prdata = result;
                default: prdata = 0;
            endcase
        end else begin
            prdata = 0;
        end
    end

endmodule
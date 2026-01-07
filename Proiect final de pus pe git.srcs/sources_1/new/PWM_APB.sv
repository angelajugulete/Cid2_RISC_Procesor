
module PWM_APB(
//conexiuni APB
input logic pclk,
input logic preset,
input logic [9:0] paddr,
input logic psel,
input logic penable, 
input logic pwrite,
output logic [15:0] pwdata, //output din master catre periferic
output logic [15:0] prdata, //read data e input pentru master
input logic pready,
//PWM out
output logic pwm_out
    );
    
    
    logic [15:0] counter;
    logic reset;
    logic configure; // Bitul de stop/start
    logic [15:0] limit_period, limit_duty;
    logic period_reset;
    // Logica pentru Counter (Secvential)
    always_ff@(posedge pclk)
    begin
        if(preset)
            begin
                counter <= 0;
            end
         else 
            begin
            counter <= counter + 1;
            end
    
    end
    
    always_ff@(posedge pclk)
    begin 
        if(preset)
        begin
            configure <= 0;
            limit_period <= 0;
            limit_duty <= 0;
        end
        else if(psel & pwrite & penable)//cand unul din ele este 1
        begin 
            case(paddr)
                0: configure <= pwdata[0];
                1: limit_period <= pwdata;
                2: limit_duty <= pwdata;
            endcase
        end
    end
    //  Logica de control semnale
    assign pwm_out = counter < limit_duty;
    assign period_reset = counter >= (limit_period - 1);
    assign reset = preset | configure | period_reset;
    
    assign pready = 1;
    // Citirea registrelor (Combinational)
    always_comb begin
        if(psel & penable & pready & ~pwrite)//toate trb sa fie citire sa am citire
            begin
                case(paddr)
                    0: prdata = {15'b0, configure};//pt ca prdata are 16b 
                    1: prdata = limit_period;// astea mi se dau 0 : configure; 1 : limit_period; 2:limit_duty
                    2: prdata = limit_duty;
                    default: prdata = 0;
                    endcase
            end
            else prdata = 0;
    end
endmodule

module PC(
    input logic clock, 
    input logic reset, 
    input logic en,
    input logic do_jump, 
    input logic [7:0] jump_value,
    output logic [7:0] pc 
    );
    always_ff@(posedge clock)
        begin
        if(reset==1) pc<=0;
        else if(en==1)
                if(do_jump==1) pc<=jump_value;
                else pc<=pc+1;
            else pc<=pc; //optional, comportament obisnuit 
        end
endmodule

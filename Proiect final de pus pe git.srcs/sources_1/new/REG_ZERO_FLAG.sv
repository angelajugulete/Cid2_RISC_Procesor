module REG_ZERO_FLAG(
    input logic clock,
    input logic in,
    output logic out  
    );
always_ff@(posedge clock) begin 
    out<=in; //din motive de simulator
end

endmodule

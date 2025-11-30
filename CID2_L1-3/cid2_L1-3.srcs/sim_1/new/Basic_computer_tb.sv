`timescale 1ns / 1ps

module Basic_computer_tb();
logic clk_tb;
logic rst_tb;

basic_computer dut ( 
    .clk(clk_tb),
    .rst(rst_tb)
);
    
    initial
    begin
        clk_tb = 0;
        forever #5 clk_tb = ~clk_tb;  //blocant // din 5 in 5ns isi neaga valoarea
    end
/*    
    initial
    begin
        rst_tb <= 1;
        #10 rst_tb <= 0; //ca sa mi se sincronizeze fata de clk
        #300;
        $stop();
    
    end
 */   
 
    //asta se fol in industrie 
    initial
     begin
        rst_tb <= 1;
        @(posedge clk_tb);//asteapta un posedge de ceas
        rst_tb <= 0; //ca sa mi se sincronizeze fata de clk
        #300;
        $stop();
    
    end
    
    initial begin
      //dut.instr_mem0.mem_instr[adresa] = valoarea instr;
        dut.instr_mem0.mem_instr[0] = 32'b1010_0101_0000_0000__0000_0000_0000_1010;// LOAD_R5_operand0_operand1_valoarea pe 16b=10
        dut.instr_mem0.mem_instr[1] = 32'b1010_1000_0000_0000__0000_0000_0001_0000;
        dut.instr_mem0.mem_instr[2] = 32'b0001_0011_0101_1000__0000_0000_0000_0000;
        dut.instr_mem0.mem_instr[3] = 32'b1101_0000_0011_0101__0000_0000_0000_0000;
        dut.instr_mem0.mem_instr[4] = 32'b1110_0001_0101_0000__0000_0000_0000_0000; 
        dut.instr_mem0.mem_instr[5] = 32'b1111_0000_0000_0000__0000_0000_0000_0000;
        end
endmodule
//cand HALT nu se mai modifica e ok s a facut LOAD
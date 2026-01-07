`timescale 1ns / 1ps
module basic_computer_TB();
    logic clock_tb, reset_tb;
    
    basic_computer DUT(
    .clock(clock_tb),
    .reset(reset_tb) 
    );
    
    
    initial begin 
    clock_tb=0;
    forever #5 clock_tb=~clock_tb;
    end
    
    initial begin
    reset_tb<=1;
    @(posedge clock_tb); //asteapta primul front de ceas, se reseteaza, dupa inactivez resetul
    reset_tb<=0;
    #300;
    $stop();
    end
    
    initial begin //trebuie sa scriem memoria de instructiuni prin ierarhie
    DUT.instr_mem0.mem_instr[0]=32'b1010_0101_0000_0000___0000_0000_0000_1010; //R[5]=10; unde nu sunt operanzi, substituim cu zerouri
    DUT.instr_mem0.mem_instr[1]=32'b1010_0110_0000_0000___0000_0000_0000_0010; //R[6]=2 value load
    DUT.instr_mem0.mem_instr[2]=32'b1010_1111_0000_0000___0000_0000_0000_0000; //R[15]=0 value load
    DUT.instr_mem0.mem_instr[3]=32'b1010_1000_0000_0000___0000_0000_0001_0000; //R[8]=16;
    DUT.instr_mem0.mem_instr[4]=32'b0001_0011_0101_1000___0000_0000_0000_0000;//R[3]=R[5]+R[8]; valoarea este dont care, substituim cu zerouri
    DUT.instr_mem0.mem_instr[5]=32'b0010_0000_0101_0110___0000_0000_0000_0000;//R[0]=R[5]-R[6] SUB;
    DUT.instr_mem0.mem_instr[6]=32'b0000_0001_0101_0111___1010_1100_0101_0000;//NOP
    DUT.instr_mem0.mem_instr[7]=32'b0011_0100_0000_0011___0000_0000_0000_0000;//R[4]=R[0]*R[3] MULT;
    DUT.instr_mem0.mem_instr[8]=32'b0100_0010_0000_0100___0000_0000_0000_0000;//R[2]=R[4]>>1 SHIFT 1 RIGHT;
    DUT.instr_mem0.mem_instr[9]=32'b0101_0001_0101_0111___1010_1100_0101_0000;//nimic
    DUT.instr_mem0.mem_instr[10]=32'b0110_0111_0010_0100___0000_0000_0000_0000;//R[7]=R[2]&R[4] AND;
    DUT.instr_mem0.mem_instr[11]=32'b0111_1001_0010_0100___0000_0000_0000_0000;//R[9]=R[2]|R[4] OR;
    DUT.instr_mem0.mem_instr[12]=32'b1000_1011_0010_0100___0000_0000_0000_0000;//R[11]=R[2]^R[4] XOR;
    DUT.instr_mem0.mem_instr[13]=32'b1001_0001_0101_0111___1010_1100_0101_0000;//nimic
    DUT.instr_mem0.mem_instr[14]=32'b1101_0000_0011_0101__0000_0000_0000_0000;//mem[R[5]]=R[3]; destinatia nu apare in expresia operatiei STORE, punem zerouri
    DUT.instr_mem0.mem_instr[15]=32'b1110_0001_0101_0000___0000_0000_0000_0000;//R[1]=mem[R[5]];
    DUT.instr_mem0.mem_instr[16]=32'b1011_0000_0000_1000___0000_0000_0001_0010;//JMP la instructiunea 18
    DUT.instr_mem0.mem_instr[18]=32'b1001_0001_0101_0111___1010_1100_0101_0000;//nimic (vreau zero_flag setat pentru JMPZ)
    DUT.instr_mem0.mem_instr[19]=32'b1100_0000_0000_1111___0000_0000_0001_0101;//JMPZ la instructiunea 21
    DUT.instr_mem0.mem_instr[21]=32'b1111_0000_0000_0000___0000_0000_0000_0000;//HALT
    end
    /*
    initial begin
    reset_tb<=1;
    #10 reset_tb<=0; //dupa o perioada de ceas, putem inactiva resetul //cazul 1.
    #300 $stop();
    end
    */
    
    
endmodule

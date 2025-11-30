
module control_block(

input logic [3:0] opcode,
input logic zero_flag,
output logic ralu_w_en,
output logic pc_en,
output logic do_jump,
output logic data_mem_w_en
    );
    
    always_comb begin
    
    case(opcode)
    
    0: begin
        ralu_w_en = 0;    //nu scriu in Register_file R[dest]
        pc_en  = 1;       //sa trec la instructiunea urm  
        do_jump = 0;      //nu am salt 
        data_mem_w_en = 0;//nu  scriu in mem
    end
     1: begin
        ralu_w_en = 1;   
        pc_en  = 1;       
        do_jump = 0;      
        data_mem_w_en = 0;
    end
     2: begin
        ralu_w_en = 1;   
        pc_en  = 1;       
        do_jump = 0;      
        data_mem_w_en = 0;
    end
     3: begin
        ralu_w_en = 1;   
        pc_en  = 1;       
        do_jump = 0;      
        data_mem_w_en = 0;
    end
     4: begin
        ralu_w_en = 1;   
        pc_en  = 1;       
        do_jump = 0;      
        data_mem_w_en = 0;
    end
     5: begin
        ralu_w_en = 0;   // nici o comanda  
        pc_en  = 1;       
        do_jump = 0;      
        data_mem_w_en = 0;
    end
     6: begin
        ralu_w_en = 1;   
        pc_en  = 1;       
        do_jump = 0;      
        data_mem_w_en = 0;
    end
     7: begin
        ralu_w_en = 1;   
        pc_en  = 1;       
        do_jump = 0;      
        data_mem_w_en = 0;
    end
     8: begin
        ralu_w_en = 1;   
        pc_en  = 1;       
        do_jump = 0;      
        data_mem_w_en = 0;
    end
    9: begin
        ralu_w_en = 0;   // n am nimic de scris in reg
        pc_en  = 1;       
        do_jump = 0;      
        data_mem_w_en = 0;
    end
     10: begin           //PC = value_from_instr
        ralu_w_en = 1;   
        pc_en  = 1;       
        do_jump = 0;      
        data_mem_w_en = 0;
    end
     11: begin
        ralu_w_en = 0;   //nu mai vr sa salvez
        pc_en  = 1;       
        do_jump = 1;     //FAC JUMP
        data_mem_w_en = 0;
    end
     12: begin           //if Z_flag: PC = value_from_instr
        ralu_w_en = 0;
        pc_en  = 1; // PC este activat indiferent dac? saltul se face sau nu
        data_mem_w_en = 0;
        
        if(zero_flag) begin 
            do_jump = 1; // Saltul se execut?
        end
        else begin
            do_jump = 0; // Se face PC = PC + 1
        end
end
     13: begin
        ralu_w_en = 0;  //nu aici
        pc_en  = 1;       
        do_jump = 0;      
        data_mem_w_en = 1; //scriu in mem
    end
     14: begin
        ralu_w_en = 1;   //acum scriu aici
        pc_en  = 1;       
        do_jump = 0;      
        data_mem_w_en = 0;
    end
     15: begin
        ralu_w_en = 0;   
        pc_en  = 0;       
        do_jump = 0;      
        data_mem_w_en = 0;
    end
     default:
     begin
        ralu_w_en = 0;   
        pc_en  = 0;       
        do_jump = 0;      
        data_mem_w_en = 0;
    end 
    
    endcase
    
end
    
endmodule

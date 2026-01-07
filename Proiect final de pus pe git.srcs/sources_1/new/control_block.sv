module control_block(
    input logic [3:0] opcode, 
    input logic zero_flag, 
    output logic ralu_w_en, 
    output logic pc_en, 
    output logic do_jump, 
    output logic data_mem_w_en
    );
    
    always_comb
    begin
        case(opcode)//case echivalent cu 4 muxuri pentru fiecare dintre cele 4 iesiri
        0: begin 
        ralu_w_en=0;
        pc_en=1;
        do_jump=0;
        data_mem_w_en=0;
        end
        
        1: begin //adunare
        ralu_w_en=1; //salvam rezultatul
        pc_en=1; //vrem sa trecem la instr urmatoare
        do_jump=0; //nu sarim
        data_mem_w_en=0; //nu scriem in memoria externa, sunt operatii separate pentru ea
        end
        
        2: begin //scadere
        ralu_w_en=1; //rezultatul trebuie scris in registre
        pc_en=1;
        do_jump=0;
        data_mem_w_en=0;
        end
        
        3: begin 
        ralu_w_en=1;
        pc_en=1;
        do_jump=0;
        data_mem_w_en=0;
        end
        
        4: begin 
        ralu_w_en=1;
        pc_en=1;
        do_jump=0;
        data_mem_w_en=0;
        end
        
        5: begin 
        ralu_w_en=0;
        pc_en=1; //vrem sa trecem de ceva ce nu are sens, daca ramane in 0 se intepeneste, il scoatem cu un reset
        do_jump=0;
        data_mem_w_en=0;
        end
        
        6: begin 
        ralu_w_en=1;
        pc_en=1;
        do_jump=0;
        data_mem_w_en=0;
        end
        
        7: begin 
        ralu_w_en=1;
        pc_en=1;
        do_jump=0;
        data_mem_w_en=0;
        end
        
        8: begin 
        ralu_w_en=1;
        pc_en=1;
        do_jump=0;
        data_mem_w_en=0;
        end
        
        9: begin 
        ralu_w_en=0;
        pc_en=1;
        do_jump=0;
        data_mem_w_en=0;
        end
        
        10: begin 
        ralu_w_en=1;
        pc_en=1;
        do_jump=0;
        data_mem_w_en=0;
        end
        
        11: begin 
        ralu_w_en=0; //nu se modifica registrii
        pc_en=1;
        do_jump=1; //vreau sa fac jump, e afectat doar pc
        data_mem_w_en=0;
        end
        
        12: begin 
        ralu_w_en=0;
        data_mem_w_en=0;
        pc_en=1;
        if(zero_flag==1) do_jump=1;
        else do_jump=0;
        end
        
        13: begin 
        ralu_w_en=0;
        pc_en=1;
        do_jump=0;
        data_mem_w_en=1;
        end
        
        14: begin 
        ralu_w_en=1; //vreau sa salvez rezultatul in registru
        pc_en=1;
        do_jump=0;
        data_mem_w_en=0;//datele vin din memorie, nu o sa salvez acolo
        end
        
        15: begin 
        ralu_w_en=0;
        pc_en=0;
        do_jump=0;
        data_mem_w_en=0;
        end
        
        default: begin 
        ralu_w_en=0;
        pc_en=0;
        do_jump=0;
        data_mem_w_en=0;
        end
        endcase //se mai poate compacta case-ul
    end 
endmodule

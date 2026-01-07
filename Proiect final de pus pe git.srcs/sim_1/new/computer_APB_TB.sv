`timescale 1ns / 1ps

module computer_APB_TB();
    logic clk;
    logic rst;

    // Instantierea sistemului tau TOP
    computer_APB DUT (
        .clock(clk),
        .reset(rst)
    );

    // Generarea ceasului
    always #5 clk = ~clk;

    initial begin
        // Initializari
        clk = 0;
        rst = 1;
        
        // Incarcam un program de test in memoria de instructiuni (Cod Masina)
        // Adresa 3072 = MEAN_APB config
        // Adresa 3073 = data_a, 3074 = data_b, etc.
        
        // Simulam incarcarea memoriei (aceasta parte depinde de cum ai facut instr_mem)
        // Exemplu: VALUE_LOAD R1, 10 -> STORE R1, 3073 (data_a)
        DUT.instr_mem_0.mem_instr[0] = 32'h0110000A; // LOAD R1, 10
        DUT.instr_mem_0.mem_instr[1] = 32'hD1000C01; // STORE R1, 3073 (Adresa 1 a MEAN_APB)
        
        DUT.instr_mem_0.mem_instr[2] = 32'h02100014; // LOAD R2, 20
        DUT.instr_mem_0.mem_instr[3] = 32'hD2000C02; // STORE R2, 3074 (Adresa 2 a MEAN_APB)
        
        DUT.instr_mem_0.mem_instr[4] = 32'h0310001E; // LOAD R3, 30
        DUT.instr_mem_0.mem_instr[5] = 32'hD3000C03; // STORE R3, 3075 (Adresa 3 a MEAN_APB)
        
        DUT.instr_mem_0.mem_instr[6] = 32'h04100028; // LOAD R4, 40
        DUT.instr_mem_0.mem_instr[7] = 32'hD4000C04; // STORE R4, 3076 (Adresa 4 a MEAN_APB)
        
        // Pornire calcul: STORE #1 in adresa 3072 (configure)
        DUT.instr_mem_0.mem_instr[8] = 32'h05100001; // LOAD R5, 1
        DUT.instr_mem_0.mem_instr[9] = 32'hD5000C00; // STORE R5, 3072
        
        // Citire rezultat (candva dupa calcul)
        DUT.instr_mem_0.mem_instr[10] = 32'hE6000C05; // LOAD R6, 3077 (result de la MEAN_APB)
        DUT.instr_mem_0.mem_instr[11] = 32'hF0000000; // HALT

        #20 rst = 0; // Eliberam resetul
        
        // Asteptam ca programul sa ruleze
        wait(DUT.processor0.instr_mem_addr_read == 8'd11);
        
        $display("Calcul terminat!");
        $display("Rezultat in R6: %d", DUT.processor0.ralu1.register_file0.registre[6]);
        
        #100 $finish;
    end
endmodule
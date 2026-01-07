module APB_Master( 
//APB trebuie sa comunice cu procesorul, ingterfata cu procesorul
    input logic clock, 
    input logic reset, //semnale pentru ca avem nevoie de un registru de stare al automatului 
    input logic [15:0] data_mem_addr_read, //daca in basic_computer iese din procesor, intra in APB_Master
    input logic [15:0] data_mem_addr_write,
    input logic [15:0] data_mem_data_write,
    //input logic data_mem_w_en, //il stergem pentru ca e generat de wr si rd_transfer
    output logic [15:0] data_mem_data_read, //input pentru memorie, output pentru APB
    output logic block_pc, //semnalul care imi blocheaza numaratorul
    input logic wr_transfer, 
    input logic rd_transfer, //semnale de intrare pe baza carora se face trecerea intre IDLE si ACCES
    
   // APB efectiv
    output logic pclk, //output pentru ca le trimite
    output logic preset,
    output logic [9:0] paddr,
    output logic psel, 
    output logic penable, 
    output logic pwrite, 
    output logic [15:0] pwdata, //output din master catre periferic
    input logic [15:0] prdata, //read data e input pentru master
    input logic pready, //provine de la periferic
    output logic [1:0] periferal_select //il adaug ca sa extrag cei 2 biti ai adresei de care am nevoie in top
    );
    
    localparam IDLE = 0;
    localparam ACCES = 1;
    localparam TRANSFER = 2;
    
    logic [1:0] state, state_next;
    
    // Registru de stare
    always_ff@(posedge clock) begin
        if(reset==1) state<=IDLE;
        else state<=state_next;
    end
    
    //CLC stare urmatoare
    
    always_comb begin
        state_next=state; //stare implicita
        case(state)
            IDLE: if(wr_transfer==1 || rd_transfer==1) state_next=ACCES;
            ACCES: state_next = TRANSFER;
            TRANSFER: begin 
                if(pready==1) begin
                    if(wr_transfer==1 || rd_transfer ==1) state_next=ACCES;
                    else state_next=IDLE;
                end
            end
        endcase
    end 
    
    //CLC calcul iesiri
    assign pclk=clock;
    assign preset=reset; //nu au treaba cu starea automatului, clock si reset care merg mai departe sunt clock si reset ale sistemului
    always_comb begin
        data_mem_data_read=0; //se duce catre procesor
        block_pc=0;
        paddr=0;
        psel=0;
        pwrite=0;
        pwdata=0;
        penable=0;
        periferal_select = 0;
        
        case(state)
            IDLE: begin 
                if(wr_transfer==1 || rd_transfer==1) block_pc=1; //blochez counterul imediat ce incep un transfer
            
            end
            ACCES: begin
               block_pc=1;
               paddr=(wr_transfer==1)? data_mem_addr_write:data_mem_addr_read; //daca nu am read, am write, nu le pot avea pe amandoua simultan
               periferal_select = (wr_transfer==1)? data_mem_addr_write[11:10]:data_mem_addr_read[11:10];// Selectam perifericul pe baza bitilor 11 si 10
               psel=1;
               penable = 0; // Faza de SETUP //in primul ciclu de transfer 
               pwrite=wr_transfer; //1 in cazul scrierii si 0 in cazul citirii
               pwdata=(wr_transfer==1)? data_mem_data_write:0; //daca avem un transfer, il legam la data_mem, altfel ducem linia in 0
            end
            TRANSFER: begin
              
               block_pc = ~pready; //vrem sa se desfasoare back to back, deci il deblocam cand pready devine 1-la urmatorul front de ceas poate astepta urmatoarea instructiune pentru a vedea daca am un load sau un store;
               paddr=(wr_transfer==1)? data_mem_addr_write:data_mem_addr_read; 
               periferal_select = (wr_transfer==1)? data_mem_addr_write[11:10]:data_mem_addr_read[11:10];
               psel=1;
               penable=0;  
               pwrite=wr_transfer; 
               pwdata=(wr_transfer==1)? data_mem_data_write:0;
               
                if (pready && ~pwrite)
                    data_mem_data_read = prdata;
                else
                    data_mem_data_read = 0;
            end //se citeste informatie relevanta la momentul de timp T3
            
        endcase
    end
endmodule

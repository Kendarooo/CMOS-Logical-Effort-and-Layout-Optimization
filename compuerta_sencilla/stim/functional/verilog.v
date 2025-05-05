//Verilog HDL for "compuerta_sencilla", "stim" "functional"


module stim (output reg A, B, C, D);
    initial begin
        A = 1'b0;
        B = 1'b0;
        C = 1'b0;
        D = 1'b0;
        #2;
        
        A = 1'b0;
        B = 1'b0;
        C = 1'b0;
        D = 1'b1;
        #2;
        
        A = 1'b0;
        B = 1'b0;
        C = 1'b1;
        D = 1'b0;
        #2;
        
        A = 1'b0;
        B = 1'b0;
        C = 1'b1;
        D = 1'b1;
        #2;
        
        A = 1'b0;
        B = 1'b1;
        C = 1'b0;
        D = 1'b0;
        #2;
        
        A = 1'b0;
        B = 1'b1;
        C = 1'b0;
        D = 1'b1;
        #2;
        
        A = 1'b0;
        B = 1'b1;
        C = 1'b1;
        D = 1'b0;
        #2;
        
        A = 1'b0;
        B = 1'b1;
        C = 1'b1;
        D = 1'b1;
        #2;
        
        A = 1'b1;
        B = 1'b0;
        C = 1'b0;
        D = 1'b0;
        #2;
        
        A = 1'b1;
        B = 1'b0;
        C = 1'b0;
        D = 1'b1;
        #2;
        
        A = 1'b1;
        B = 1'b0;
        C = 1'b1;
        D = 1'b0;
        #2;
        
        A = 1'b1;
        B = 1'b0;
        C = 1'b1;
        D = 1'b1;
        #2;
        
        A = 1'b1;
        B = 1'b1;
        C = 1'b0;
        D = 1'b0;
        #2;
        
        A = 1'b1;
        B = 1'b1;
        C = 1'b0;
        D = 1'b1;
        #2;
        
        A = 1'b1;
        B = 1'b1;
        C = 1'b1;
        D = 1'b0;
        #2;
        
        A = 1'b1;
        B = 1'b1;
        C = 1'b1;
        D = 1'b1;
        #2;
        
        $finish;
    end
endmodule

//Verilog HDL for "compuerta_sencilla", "comp_sencilla" "functional"


module comp_sencilla ( 
	input wire A,
	input wire B,
	input wire C,
	input wire D,
	output Q
);
	assign Q=(A+B)&(C+D);
endmodule

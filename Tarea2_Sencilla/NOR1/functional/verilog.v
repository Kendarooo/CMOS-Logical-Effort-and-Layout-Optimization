//Verilog HDL for "Tarea2_Sencilla", "NOR1" "functional"


module NOR1 ( 
	input wire A,
	input wire B,
	output E
);

	assign E = !(A+B);

endmodule

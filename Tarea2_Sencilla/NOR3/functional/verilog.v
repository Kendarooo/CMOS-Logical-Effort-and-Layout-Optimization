//Verilog HDL for "Tarea2_Sencilla", "NOR3" "functional"


module NOR3 ( 
	input wire E,
	input wire F,
	output Q
);

	assign Q=!(E+F);

endmodule

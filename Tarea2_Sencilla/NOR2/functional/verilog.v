//Verilog HDL for "Tarea2_Sencilla", "NOR2" "functional"


module NOR2 ( 
	input wire C,
	input wire D,
	output F
);

	assign F=!(C+D);

endmodule

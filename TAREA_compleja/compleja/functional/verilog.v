//Verilog HDL for "TAREA_SIMP", "3nor" "funtional"


module \compleja  (
	input wire A,
	input wire B,
	input wire C,
	input wire D,
	output Q
 );

	assign Q = (A+B)&(C+D);

endmodule

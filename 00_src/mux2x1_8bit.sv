module mux2x1_8bit (
   input  logic s,	
	input  logic [7:0] d0,
   input  logic [7:0] d1,
   output logic [7:0] y
	);
	
	mux u_mux0 (
		.s(s),
		.d0(d0[0]),
		.d1(d1[0]),
		.y(y[0])
		);
		
	mux u_mux1 (
		.s(s),
		.d0(d0[1]),
		.d1(d1[1]),
		.y(y[1])
		);		

	mux u_mux2 (
		.s(s),
		.d0(d0[2]),
		.d1(d1[2]),
		.y(y[2])
		);
		
	mux u_mux3 (
		.s(s),
		.d0(d0[3]),
		.d1(d1[3]),
		.y(y[3])
		);
		
	mux u_mux4 (
		.s(s),
		.d0(d0[4]),
		.d1(d1[4]),
		.y(y[4])
		);		

	mux u_mux5 (
		.s(s),
		.d0(d0[5]),
		.d1(d1[5]),
		.y(y[5])
		);
		
	mux u_mux6 (
		.s(s),
		.d0(d0[6]),
		.d1(d1[6]),
		.y(y[6])
		);		

	mux u_mux7 (
		.s(s),
		.d0(d0[7]),
		.d1(d1[7]),
		.y(y[7])
		);
		
endmodule
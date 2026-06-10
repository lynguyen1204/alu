module mux (
    input  logic s,
    input  logic d0,
    input  logic d1,
    output logic y
);

    logic s_n;
	 assign s_n = ~s;
	 assign  y = (d1 & s) | (d0 & s_n);
	 
endmodule
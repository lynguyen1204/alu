module alu (
    input  logic  [7:0] a,
    input  logic  [7:0] b,
    input  logic  [2:0] op,
    output logic  [7:0] result,
    output logic  v,
    output logic  c,
    output logic  n,
    output logic  z
);

    logic [7:0] mux2x1_result;
    logic [7:0] b_n;
    logic [7:0] sum_result;
    logic cout;
	 logic [7:0] sll_result;
    logic [7:0] slr_result;    
    logic [7:0] and_result;
    logic [7:0] or_result;
    logic [7:0] not_result;
    logic op_check;


    assign b_n = ~b;
    mux2x1_8bit u_mux2x1 (
        .d0(b),
        .d1(b_n),
        .s(op[0]),
        .y(mux2x1_result)
    );

    sum u_sum (
        .a(a),
        .b(mux2x1_result),
        .cin(op[0]),
        .s(sum_result),
        .cout(cout)
    );

    slr u_slr (
        .a(a),
        .shamt(b[2:0]),
        .y(slr_result)
    );

    sll u_sll (
        .a(a),
        .shamt(b[2:0]),
        .y(sll_result)
    );

    assign and_result = a & b;
    assign or_result = a | b;
    assign not_result = ~a;

    assign op_check = ~(op[2] || op[1]);
    assign v = ~(a[7] ^ b[7] ^ op[0]) & (a[7] ^ sum_result[7]) & op_check;
    assign c = cout & op_check;
    assign n = result[7];
    assign z = (result == 8'b0);
	 
	 logic [7:0] mux4_1, mux4_2, mux4_3, mux4_4, mux2_1, mux2_2;
    mux2x1_8bit u_mux4_1 (.s(op[0]), .d0(sum_result), .d1(sum_result), .y(mux4_1));
	 mux2x1_8bit u_mux4_2 (.s(op[0]), .d0(sll_result), .d1(slr_result), .y(mux4_2));
	 mux2x1_8bit u_mux4_3 (.s(op[0]), .d0(and_result), .d1(or_result), .y(mux4_3));
	 mux2x1_8bit u_mux4_4 (.s(op[0]), .d0(not_result), .d1(a), .y(mux4_4));
	 mux2x1_8bit u_mux2_1 (.s(op[1]), .d0(mux4_1), .d1(mux4_2), .y(mux2_1));
	 mux2x1_8bit u_mux2_2 (.s(op[1]), .d0(mux4_3), .d1(mux4_4), .y(mux2_2));
	 mux2x1_8bit u_mux1 (.s(op[2]), .d0(mux2_1), .d1(mux2_2), .y(result));	 
	  
endmodule
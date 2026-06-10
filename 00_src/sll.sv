module sll (
    input  logic [7:0] a,
    input  logic [2:0] shamt,
    output logic [7:0] y
);

    // Stage 1: shift by 4
    logic [7:0] stage1;
    mux mux1_0 (.s(shamt[2]), .d0(a[7]), .d1(a[3]), .y(stage1[7]));
    mux mux1_1 (.s(shamt[2]), .d0(a[6]), .d1(a[2]), .y(stage1[6]));
    mux mux1_2 (.s(shamt[2]), .d0(a[5]), .d1(a[1]), .y(stage1[5]));
    mux mux1_3 (.s(shamt[2]), .d0(a[4]), .d1(a[0]), .y(stage1[4]));
    mux mux1_4 (.s(shamt[2]), .d0(a[3]), .d1(1'b0), .y(stage1[3]));
    mux mux1_5 (.s(shamt[2]), .d0(a[2]), .d1(1'b0), .y(stage1[2]));
    mux mux1_6 (.s(shamt[2]), .d0(a[1]), .d1(1'b0), .y(stage1[1]));
    mux mux1_7 (.s(shamt[2]), .d0(a[0]), .d1(1'b0), .y(stage1[0]));

    // Stage 2: shift by 2
    logic [7:0] stage2;
    mux mux2_0 (.s(shamt[1]), .d0(stage1[7]), .d1(stage1[5]), .y(stage2[7]));
    mux mux2_1 (.s(shamt[1]), .d0(stage1[6]), .d1(stage1[4]), .y(stage2[6]));
    mux mux2_2 (.s(shamt[1]), .d0(stage1[5]), .d1(stage1[3]), .y(stage2[5]));
    mux mux2_3 (.s(shamt[1]), .d0(stage1[4]), .d1(stage1[2]), .y(stage2[4]));
    mux mux2_4 (.s(shamt[1]), .d0(stage1[3]), .d1(stage1[1]), .y(stage2[3]));
    mux mux2_5 (.s(shamt[1]), .d0(stage1[2]), .d1(stage1[0]), .y(stage2[2]));
    mux mux2_6 (.s(shamt[1]), .d0(stage1[1]), .d1(1'b0), .y(stage2[1]));
    mux mux2_7 (.s(shamt[1]), .d0(stage1[0]), .d1(1'b0), .y(stage2[0]));

    // Stage 3: shift by 1
    mux mux3_0 (.s(shamt[0]), .d0(stage2[7]), .d1(stage2[6]), .y(y[7]));
    mux mux3_1 (.s(shamt[0]), .d0(stage2[6]), .d1(stage2[5]), .y(y[6]));
    mux mux3_2 (.s(shamt[0]), .d0(stage2[5]), .d1(stage2[4]), .y(y[5]));
    mux mux3_3 (.s(shamt[0]), .d0(stage2[4]), .d1(stage2[3]), .y(y[4]));
    mux mux3_4 (.s(shamt[0]), .d0(stage2[3]), .d1(stage2[2]), .y(y[3]));
    mux mux3_5 (.s(shamt[0]), .d0(stage2[2]), .d1(stage2[1]), .y(y[2]));
    mux mux3_6 (.s(shamt[0]), .d0(stage2[1]), .d1(stage2[0]), .y(y[1]));
    mux mux3_7 (.s(shamt[0]), .d0(stage2[0]), .d1(1'b0), .y(y[0]));
endmodule 
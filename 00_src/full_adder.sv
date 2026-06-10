module full_adder (
    input  logic a,
    input  logic b,
    input  logic cin,

    output logic s,
    output logic  p,
    output logic cout
);

    always_comb begin
        s = a ^ b ^ cin;
        p = a ^ b;
        cout = (a & b) | (cin & (a ^ b));
    end

endmodule
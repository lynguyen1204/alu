`timescale 1ns / 1ps

module tb_alu;

    // 1. Khai bao cac tin hieu ngo vao kich thich
    logic [7:0] A_i;
    logic [7:0] B_i;
    logic [2:0] ALU_op_i;

    // 2. Khai bao cac tin hieu ngo ra nhan phan hoi tu bo ALU
    logic [7:0] ALU_RESULT_o;
    logic [3:0] ALU_FLAGS_o; // Thu tu map thuc te: [3]=V, [2]=C, [1]=N, [0]=Z

    // 3. Khoi tao thuc the bo ALU can kiem tra (Unit Under Test - UUT)
    alu uut (
        .a(A_i),
        .b(B_i),
        .op(ALU_op_i),
        .result(ALU_RESULT_o),
        .v(ALU_FLAGS_o[3]),
        .c(ALU_FLAGS_o[2]),
        .n(ALU_FLAGS_o[1]),
        .z(ALU_FLAGS_o[0])
    );

    // Bien dung cho vong lap va bo dem ket qua
    integer op_idx;
    integer pass_count = 0;
    integer fail_count = 0;

    // Cac bien luu ket qua tinh toan cua Golden Model de doi chieu
    logic [7:0] exp_res;
    logic exp_v, exp_c, exp_n, exp_z;

    // 4. Tien trinh cap tin hieu kiem thu va tu dong check PASS/FAIL
    initial begin
        $display("Thoi gian\t A_i\t\t B_i\t\t Op\t Ket qua thuc te\t Co(VCNZ)");
        
        // =================================================================
        // TEST VECTOR 1 (Dua theo Table 4): A = 0000_0000, B = 0101_0101
        // =================================================================
        $display("\n[TEST SET 1] Chay Test Vector mau 1 (Table 4)...");
        A_i = 8'b0000_0000;
        B_i = 8'b0101_0101;
        
        for (op_idx = 0; op_idx < 8; op_idx = op_idx + 1) begin
            ALU_op_i = op_idx[2:0];
            #10;
            
            execute_golden_model();
            check_result();
        end

        // =================================================================
        // TEST VECTOR 2 (Dua theo Table 5): A = 1111_1111, B = 0110_0110
        // =================================================================
        $display("\n[TEST SET 2] Chay Test Vector mau 2 (Table 5)...");
        A_i = 8'b1111_1111;
        B_i = 8'b0110_0110;
        
        for (op_idx = 0; op_idx < 8; op_idx = op_idx + 1) begin
            ALU_op_i = op_idx[2:0];
            #10;
            
            execute_golden_model();
            check_result();
        end

        // =================================================================
        // TEST VECTOR 3 (Dua theo Table 6): A = 0010_1010, B = 1001_1111
        // =================================================================
        $display("\n[TEST SET 3] Chay Test Vector mau 3 (Table 6)...");
        A_i = 8'b0010_1010;
        B_i = 8'b1001_1111;
        
        for (op_idx = 0; op_idx < 8; op_idx = op_idx + 1) begin
            ALU_op_i = op_idx[2:0];
            #10;
            
            execute_golden_model();
            check_result();
        end

        // =================================================================
        // BAO CAO TONG KET (SUMMARY REPORT)
        // =================================================================
        $display("\n====================================================");
        $display("[KET QUA MO PHONG TONG LUC]");
        $display(" - TONG SO TESTCASE DAT (PASS): %0d", pass_count);
        $display(" - TONG SO TESTCASE LOI (FAIL): %0d", fail_count);
        $display("====================================================");
        
        if (fail_count == 0)
            $display("[CHUC MUNG] Mach ALU hoat dong hoan hao, khong co loi logic!");
        else
            $display("[CANH BAO] Phat hien loi o muc logic, vui long sua lai thiet ke RTL.");
            
        $finish;
    end

    // Task phu trach tinh toan ket qua chuan ly thuyet (Golden Model)
    task execute_golden_model;
        begin
            case (ALU_op_i)
                3'b000: {exp_c, exp_res} = A_i + B_i;
                3'b001: begin
                    {exp_c, exp_res} = {1'b0, A_i} + {1'b0, ~B_i} + 9'd1;
                end
                3'b010: exp_res = A_i << B_i[2:0];
                3'b011: exp_res = A_i >> B_i[2:0];
                3'b100: exp_res = A_i & B_i;
                3'b101: exp_res = A_i | B_i;
                3'b110: exp_res = ~A_i;
                3'b111: exp_res = A_i;
                default: exp_res = 8'b0;
            endcase

            exp_n = exp_res[7];
            exp_z = (exp_res == 8'b0);

            if (ALU_op_i >= 3'b010) begin
                exp_c = 1'b0;
                exp_v = 1'b0;
            end else begin
                if (ALU_op_i == 3'b000)
                    exp_v = (A_i[7] == B_i[7]) && (exp_res[7] != A_i[7]);
                else
                    exp_v = (A_i[7] != B_i[7]) && (exp_res[7] != A_i[7]);
            end
        end
    endtask

    // Task doi chieu va in ket qua PASS / FAIL truc quan
    task check_result;
        begin
            if ((ALU_RESULT_o === exp_res) && 
                (ALU_FLAGS_o[3] === exp_v) && 
                (ALU_FLAGS_o[2] === exp_c) && 
                (ALU_FLAGS_o[1] === exp_n) && 
                (ALU_FLAGS_o[0] === exp_z)) begin
                
                $display("%0t\t %b\t %b\t %b\t %b\t   %b    -> [PASS]", 
                         $time, A_i, B_i, ALU_op_i, ALU_RESULT_o, ALU_FLAGS_o);
                pass_count = pass_count + 1;
            end else begin
                $display("%0t\t %b\t %b\t %b\t %b\t   %b    -> [FAIL] *** CAN KIEM TRA ***", 
                         $time, A_i, B_i, ALU_op_i, ALU_RESULT_o, ALU_FLAGS_o);
                $display("\t -> KY VONG: Ket qua = %b, Co(VCNZ) = %b%b%b%b", 
                         exp_res, exp_v, exp_c, exp_n, exp_z);
                fail_count = fail_count + 1;
            end
        end
    endtask

endmodule
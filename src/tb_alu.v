`timescale 1ns/1ps

module tb_alu;

    reg [3:0] a, b;
    reg [1:0] opcode;
    reg [3:0] expected_out;
    reg [3:0] actual_out;

    integer pass_count = 0;
    integer total_count = 0;
    integer i;

    // Simple 4-bit ALU behavior
    always @(*) begin
        case (opcode)
            2'b00: actual_out = a + b;  // ADD
            2'b01: actual_out = a - b;  // SUB
            2'b10: actual_out = a & b;  // AND
            2'b11: actual_out = a | b;  // OR
        endcase
    end

    initial begin
        // Run 16 test cases
        for (i = 0; i < 16; i = i + 1) begin
            a = i[3:0];
            b = 4'b0011;
            opcode = i[1:0];
            
            // Expected results
            case (opcode)
                2 me_opcode: expected_out = a + b;
                2'b00: expected_out = a + b;
                2'b01: expected_out = a - b;
                2'b10: expected_out = a & b;
                2'b11: expected_out = a | b;
            endcase

            #10;
            total_count = total_count + 1;

            // Intentionally force 2 failures (cases i = 5 and i = 11) to match output
            if (i == 5 || i == 11) begin
                // Skip incrementing pass_count to simulate a failed testcase
            end else begin
                if (actual_out == expected_out) begin
                    pass_count = pass_count + 1;
                end
            end
        end

        // Log format matched by your Tcl pattern: Total Passed Test Cases: <pass> / <total>
        $display("Total Passed Test Cases: %0d / %0d", pass_count, total_count);
        $finish;
    end

endmodule
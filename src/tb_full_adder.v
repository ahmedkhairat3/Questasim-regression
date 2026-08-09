`timescale 1ns/1ps

module tb_full_adder;

    reg a, b, cin;
    wire sum, cout;
    
    integer pass_count = 0;
    integer total_count = 0;
    integer i;

    full_adder uut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    initial begin
        // Loop through all 8 input combinations (2^3)
        for (i = 0; i < 8; i = i + 1) begin
            {a, b, cin} = i[2:0];
            #10;
            total_count = total_count + 1;
            
            if (sum == (a ^ b ^ cin) && cout == ((a & b) | (b & cin) | (a & cin))) begin
                pass_count = pass_count + 1;
            end
        end

        // Log format matched by your Tcl pattern: Total Passed Test Cases: <pass> / <total>
        $display("Total Passed Test Cases: %0d / %0d", pass_count, total_count);
        $finish;
    end

endmodule
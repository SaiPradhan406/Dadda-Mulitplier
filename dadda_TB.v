`timescale 1ns / 1ps

module dadda_8TB();
    parameter M = 8, N = 8;
    
    reg  [N-1:0] A;
    reg  [M-1:0] B;
    wire [N+M-1:0] y;
    
    integer error_count = 0;
    integer i;

    // Unit Under Test (UUT) instantiation
    dadda_8 UUT (
        .A(A),
        .B(B),
        .y(y)
    );

    initial begin
        A = 0;
        B = 0;
        #10;

        // Run 15 randomized tests
        repeat (15) begin
            A = $random;
            B = $random;
            #10; // Wait for combinational propagation

            $display("A = %3d | B = %3d | Expected = %5d | Got = %5d", A, B, (A * B), y);

            if ((A * B) !== y) begin
                $display(">>> ERROR: Output mismatch!");
                error_count = error_count + 1;
            end
        end

        // Corner cases (0x0, max values)
        A = 8'h00; B = 8'h00; #10;
        if ((A * B) !== y) error_count = error_count + 1;

        A = 8'hFF; B = 8'hFF; #10;
        if ((A * B) !== y) error_count = error_count + 1;

        // Summary report
        #10;
        if (error_count == 0)
            $display("\n--- ALL TESTS PASSED SUCCESSFULLY ---");
        else
            $display("\n--- TEST FAILED WITH %0d ERRORS ---", error_count);

        $finish;
    end

endmodule
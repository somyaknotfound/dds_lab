// Corrected weighted gate testbench

`include "weighted_gate.v"

module weighted_gate_tb;  // Added semicolon

    reg w, x, y, z;       // Added semicolon, removed comma before z
    wire resolution;      // Added semicolon

    // Instantiate UUT
    weighted_vote_gate uut(
        .w(w),
        .x(x),            // Fixed order to match your original
        .y(y),
        .z(z),
        .resolution(resolution)
    );

    integer i;
    integer total_percentage;
    integer expected_result;

    initial begin
        
        w = 0; x = 0; y = 0; z = 0;

        $display("=== Weighted Voting Circuit Test ===");
        $display("Time\tw x y z\tTotal%\tRes\tExp");
        $display("----\t-------\t------\t---\t---");

        for (i = 0; i < 16; i = i + 1) begin
                {w, x, y, z} = i;
                #10;
                
                // Calculate total percentage
                total_percentage = w*40 + x*30 + y*20 + z*10;
                expected_result = (total_percentage >= 60) ? 1 : 0;
                
                // Display results
                $display("%0t\t%b %b %b %b\t%3d%%\t%b\t%b", 
                        $time, w, x, y, z, total_percentage, resolution, expected_result);
        end

        // Additional specific test cases
        $display("\n=== Key Test Cases ===");
        
        // Test case 1: w + x = 70%
        w = 1; x = 1; y = 0; z = 0; #10;
        $display("w+x (70%%): Expected=1, Got=%b", resolution);
        
        // Test case 2: w + y = 60%
        w = 1; x = 0; y = 1; z = 0; #10;
        $display("w+y (60%%): Expected=1, Got=%b", resolution);
        
        // Test case 3: x + y + z = 60%
        w = 0; x = 1; y = 1; z = 1; #10;
        $display("x+y+z (60%%): Expected=1, Got=%b", resolution);
        
        // Test case 4: w alone = 40% (should fail)
        w = 1; x = 0; y = 0; z = 0; #10;
        $display("w only (40%%): Expected=0, Got=%b", resolution);
        
        // Test case 5: x + z = 40% (should fail)
        w = 0; x = 1; y = 0; z = 1; #10;
        $display("x+z (40%%): Expected=0, Got=%b", resolution);
            
            $finish;

    end

endmodule
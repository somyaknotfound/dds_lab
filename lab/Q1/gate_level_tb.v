`include "gate_level.v"

module vote_circuit_tb;

reg A, B, C, D;
wire W, T;

// uut unit under test
vote_circuit uut (
    .A(A),
    .B(B),
    .C(C),
    .D(D),
    .W(W),
    .T(T)
);

integer i;
integer num_ones;
integer errors = 0;

initial begin
    A = 0; B = 0; C = 0; D = 0;  // Use semicolons, not commas for separate assignments
    
    $display("=== 4-Input Vote Circuit Test ===");
    $display("Time\tA B C D\tW T\tExpected W T\tStatus");
    $display("----\t-------\t---\t------------\t------");

    for (i = 0; i < 16; i = i + 1) begin  // Add increment
        {A, B, C, D} = i;
        #10;  // Add semicolon

        num_ones = A + B + C + D;

        // Fixed parentheses and logic
        if ((num_ones >= 3 && W == 1 && T == 0) ||   // Winner case
            (num_ones == 2 && W == 0 && T == 1) ||   // Tie case  
            (num_ones < 2 && W == 0 && T == 0)) begin // Loser case
            
            $display("%0t\t%b %b %b %b\t%b %b\t%b %b\t\tPASS", 
                    $time, A, B, C, D, W, T,  // Fixed: $time not &time
                    (num_ones >= 3), (num_ones == 2));

        end else begin
            $display("%0t\t%b %b %b %b\t%b %b\t%b %b\t\tFAIL", 
                    $time, A, B, C, D, W, T, 
                    (num_ones >= 3), (num_ones == 2));
            errors = errors + 1;
        end
    end

    $display("\n=== Test Summary ===");
    if (errors == 0)
        $display("All tests PASSED!");
    else
        $display("%0d tests FAILED!", errors);
        
    $finish;

end

endmodule
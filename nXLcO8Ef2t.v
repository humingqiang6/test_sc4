// Testbench for D Flip-Flop
module dff_testbench_random;

// Inputs
reg clk;
reg reset;
reg d;

// Outputs
wire q;
wire q_bar;

// Instantiate the D Flip-Flop module
d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;  // 10 time units period
end

// Test sequence
initial begin
    // Initialize
    reset = 1;
    d = 0;
    
    // Apply reset
    #10;
    
    // Release reset and test input changes
    reset = 0;
    #10;
    
    // Test different input values
    d = 1;
    #20;
    
    d = 0;
    #20;
    
    d = 1;
    #20;
    
    d = 0;
    #20;
    
    // Additional reset test
    reset = 1;
    #10;
    
    reset = 0;
    #10;
    
    // Finish simulation
    $finish;
end

// Monitor outputs
initial begin
    $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_Bar: %b", $time, reset, d, q, q_bar);
end

endmodule
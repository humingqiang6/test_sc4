// 4-bit Adder Verilog Module
module four_bit_adder (
    input [3:0] a,      // First 4-bit operand
    input [3:0] b,      // Second 4-bit operand
    input cin,          // Carry input
    output [3:0] sum,   // 4-bit sum output
    output cout         // Carry output
);

    wire [3:0] carry;  // Internal carry signals

    // Full adder for bit 0
    assign {carry[0], sum[0]} = a[0] + b[0] + cin;
    
    // Full adder for bit 1
    assign {carry[1], sum[1]} = a[1] + b[1] + carry[0];
    
    // Full adder for bit 2
    assign {carry[2], sum[2]} = a[2] + b[2] + carry[1];
    
    // Full adder for bit 3
    assign {cout, sum[3]} = a[3] + b[3] + carry[2];

endmodule
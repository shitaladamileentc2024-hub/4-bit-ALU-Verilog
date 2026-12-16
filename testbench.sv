
module alu_4bit_tb;

reg [3:0] A;
reg [3:0] B;
reg [2:0] opcode;

wire [3:0] result;
wire carry;

// DUT instantiation
alu_4bit DUT (
    .A(A),
    .B(B),
    .opcode(opcode),
    .result(result),
    .carry(carry)
);

// Simulation and waveform
initial begin

    $dumpfile("alu_waveform.vcd");
    $dumpvars(0, alu_4bit_tb);

    $display("A    B    Opcode    Result    Carry");
    $display("-----------------------------------");

    // Test 1: Addition
    A = 4'b0011; B = 4'b0010; opcode = 3'b000;
    #10;
    $display("%b %b %b %b %b", A, B, opcode, result, carry);

    // Test 2: Subtraction
    A = 4'b0110; B = 4'b0010; opcode = 3'b001;
    #10;
    $display("%b %b %b %b %b", A, B, opcode, result, carry);

    // Test 3: AND
    A = 4'b1100; B = 4'b1010; opcode = 3'b010;
    #10;
    $display("%b %b %b %b %b", A, B, opcode, result, carry);

    // Test 4: OR
    A = 4'b1100; B = 4'b1010; opcode = 3'b011;
    #10;
    $display("%b %b %b %b %b", A, B, opcode, result, carry);

    // Test 5: XOR
    A = 4'b0101; B = 4'b0011; opcode = 3'b100;
    #10;
    $display("%b %b %b %b %b", A, B, opcode, result, carry);

    // Test 6: NOT
    A = 4'b0101; B = 4'b0000; opcode = 3'b101;
    #10;
    $display("%b %b %b %b %b", A, B, opcode, result, carry);

    // Test 7: Left Shift
    A = 4'b0011; B = 4'b0000; opcode = 3'b110;
    #10;
    $display("%b %b %b %b %b", A, B, opcode, result, carry);

    // Test 8: Right Shift
    A = 4'b1100; B = 4'b0000; opcode = 3'b111;
    #10;
    $display("%b %b %b %b %b", A, B, opcode, result, carry);

    // Test 9: Overflow (15 + 1)
    A = 4'b1111; B = 4'b0001; opcode = 3'b000;
    #10;
    $display("%b %b %b %b %b", A, B, opcode, result, carry);

    // Test 10: Overflow (15 + 15)
    A = 4'b1111; B = 4'b1111; opcode = 3'b000;
    #10;
    $display("%b %b %b %b %b", A, B, opcode, result, carry);

    // Test 11: Zero + Zero
    A = 4'b0000; B = 4'b0000; opcode = 3'b000;
    #10;
    $display("%b %b %b %b %b", A, B, opcode, result, carry);

    $display("-----------------------------------");
    $display("Simulation Completed!");

    $finish;

end

endmodule

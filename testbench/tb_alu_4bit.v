
`timescale 1ns/1ps

module tb_alu_4bit;

    reg [3:0] A;
    reg [3:0] B;
    reg [2:0] S;
    wire [3:0] Y;

    // Instantiate the ALU module
    alu_4bit uut (
        .A(A),
        .B(B),
        .S(S),
        .Y(Y)
    );

    initial begin

        $display("==================================");
        $display("       4-BIT ALU TESTBENCH");
        $display("==================================");

        A = 4'b0101;
        B = 4'b0011;

        S = 3'b000;
        #10;
        $display("Addition       : A=%b B=%b Y=%b", A, B, Y);

        S = 3'b001;
        #10;
        $display("Subtraction    : A=%b B=%b Y=%b", A, B, Y);

        S = 3'b010;
        #10;
        $display("AND            : A=%b B=%b Y=%b", A, B, Y);

        S = 3'b011;
        #10;
        $display("OR             : A=%b B=%b Y=%b", A, B, Y);

        S = 3'b100;
        #10;
        $display("XOR            : A=%b B=%b Y=%b", A, B, Y);

        S = 3'b101;
        #10;
        $display("NOT A           : A=%b Y=%b", A, Y);

        S = 3'b110;
        #10;
        $display("Left Shift     : A=%b Y=%b", A, Y);

        S = 3'b111;
        #10;
        $display("Right Shift    : A=%b Y=%b", A, Y);

        $display("==================================");
        $display("       TESTING COMPLETED");
        $display("==================================");

        $finish;
    end

endmodule


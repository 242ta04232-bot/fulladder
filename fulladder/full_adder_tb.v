`timescale 1ns/1ps

module full_adder_tb;

    reg A;
    reg B;
    reg CIN;

    wire SUM;
    wire COUT;

    full_adder uut (
        .A(A),
        .B(B),
        .CIN(CIN),
        .SUM(SUM),
        .COUT(COUT)
    );

    initial begin

        // Create waveform file
        $dumpfile("../simulation/waveform.vcd");
        $dumpvars(0, full_adder_tb);

        $display("A B CIN | SUM COUT");
        $display("-----------------");

        A = 0; B = 0; CIN = 0;
        #10;
        $display("%b %b  %b  |  %b    %b", A, B, CIN, SUM, COUT);

        A = 0; B = 0; CIN = 1;
        #10;
        $display("%b %b  %b  |  %b    %b", A, B, CIN, SUM, COUT);

        A = 0; B = 1; CIN = 0;
        #10;
        $display("%b %b  %b  |  %b    %b", A, B, CIN, SUM, COUT);

        A = 0; B = 1; CIN = 1;
        #10;
        $display("%b %b  %b  |  %b    %b", A, B, CIN, SUM, COUT);

        A = 1; B = 0; CIN = 0;
        #10;
        $display("%b %b  %b  |  %b    %b", A, B, CIN, SUM, COUT);

        A = 1; B = 0; CIN = 1;
        #10;
        $display("%b %b  %b  |  %b    %b", A, B, CIN, SUM, COUT);

        A = 1; B = 1; CIN = 0;
        #10;
        $display("%b %b  %b  |  %b    %b", A, B, CIN, SUM, COUT);

        A = 1; B = 1; CIN = 1;
        #10;
        $display("%b %b  %b  |  %b    %b", A, B, CIN, SUM, COUT);

        $finish;
    end

endmodule
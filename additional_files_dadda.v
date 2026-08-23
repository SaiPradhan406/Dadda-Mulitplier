`timescale 1ns / 1ps

// Half Adder
module HA (
    input  wire a,
    input  wire b,
    output wire Sum,
    output wire Cout
);
    assign Sum  = a ^ b;
    assign Cout = a & b;
endmodule

// Full Adder / Carry-Save Adder (CSA)
module csa_dadda (
    input  wire A,
    input  wire B,
    input  wire Cin,
    output wire Y,
    output wire Cout
);
    assign Y    = A ^ B ^ Cin;
    assign Cout = (A & B) | (A & Cin) | (B & Cin);
endmodule

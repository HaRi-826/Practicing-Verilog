`timescale 1ns/1ps

module absdiff (
    input  wire [7:0] a,
    input  wire [7:0] b,
    output wire [7:0] y
);
   
    
      assign y = (a > b) ? a - b : b - a;
endmodule
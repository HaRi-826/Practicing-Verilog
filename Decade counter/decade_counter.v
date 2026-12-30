`timescale 1ns/1ps

module decade_counter (
    input  wire       clk,
    input  wire       rst,
    input  wire       en,
    output reg  [3:0] count
);
    always @(posedge clk)
        if (rst)     count <= 4'd0;
        else if (en) count <= (count == 4'd9) ? 4'd0 : count + 4'd1;
endmodule
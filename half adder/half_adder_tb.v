`timescale 1ns/1ps
module half_adder_tb();

reg a,b;
wire s,c;

half_adder dut(.a(a),.b(b),.sum(s),.carry(c));

initial begin
    $dumpfile("half_adder.vcd");
    $dumpvars(0,half_adder_tb);
    
    a=0;b=0; #10;$display("t=%0d a=%b b=%b s=%b c=%b",$time,a,b,s,c);
    a=0;b=1; #10; $display("t=%0d a=%b b=%b s=%b c=%b",$time,a,b,s,c);
    a=1;b=0; #10; $display("t=%0d a=%b b=%b s=%b c=%b",$time,a,b,s,c);
    a=1;b=1; #10; $display("t=%0d a=%b b=%b s=%b c=%b",$time,a,b,s,c);
    
    $finish;
end
endmodule
    
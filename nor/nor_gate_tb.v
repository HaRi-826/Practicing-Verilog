`timescale 1ns/1ps

module nor_gate_tb();

    reg a,b;
    wire y;
    
    nor_gate dut(.a(a),.b(b),.y(y));
    
    initial 
        $monitor("t=%0d ns a=%b b=%b y=%b",$time,a,b,y);
    
    initial begin
        a=0;b=0; #15;
        b=1;#10;
        a=1;#20;
        b=0;#5;
        $finish;
    end
 endmodule
        
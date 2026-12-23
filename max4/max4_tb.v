`timescale 1ns/1ps

module max4_tb();
    reg [3:0] a,b;
    wire [3:0] y;
    
    max4 dut (.a(a),.b(b),.y(y));
    
    initial
    
    $monitor("t=%0d ns a=%0d b=%0d y=%0d",$time,a,b,y);
    
    initial begin
        $dumpfile("max4.vcd");
        $dumpvars(0,max4_tb);
        
        a=5;b=9;#20;
        a=11;#10;
        b=14;#25;
        a=15;#15;
        
        $finish;
        end
 endmodule
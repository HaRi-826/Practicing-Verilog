`timescale 1ns/1ps

module inverter_tb ();

    reg a;
    wire y;
    
    inverter dut (
    .a(a),
    .y(y)
    );
    
    initial begin
    
        $dumpfile("inverter.vcd");
        $dumpvars(0, inverter_tb);
        
        a = 0; #10;
        $display ("t=%0d ns  a=%b  y=%b",$time,a,y);
        
        a = 1; #10;
        $display ("t=%0d ns  a=%b  y=%b",$time,a,y);
        
        $finish;
    end
        
endmodule
`timescale 1ns/1ps

module absdiff_tb ();
    reg [7:0] a,b;
    wire [7:0] y;
    
    
    absdiff dut (.a(a),.b(b),.y(y));
       
    // here we need to use a function beacue we need something with a return value   
    
    function [7:0] model;
        input [7:0] x,z;
        integer d;
        
        begin 
           d = x - z;              // d is a signed integer, so it can go negative
            if (d < 0) d = -d;
            model = d;
        end
    endfunction
    
    task check;
        input [7:0] p,q;
        
        begin
        a=p;
        b=q;
        
        #5
        
        test = test + 1;
        if (y!== model (a,b)) begin
            error = error + 1;
            $display("FAIL t=%0d a=%0d b=%0d y=%0d expected=%0d",$time,a,b,y,model(a,b));
            end
          else
            $display("PASS t=%0d a=%0d b=%0d y=%0d expected=%0d",$time,a,b,y,model(a,b));
          
       end
    endtask
    
        integer error=0;
        integer test=0;
        integer i;
        
    initial begin
        $dumpfile("ad.vcd");
        $dumpvars(0,absdiff_tb);
        
        check(0,0);
        check(120,240);
        check(100,20);
        check(255,1);
        check(0,255);
        check(255,255);
        
        for (i=0;i<200;i=i+1)
            check($random,$random);
            
    $display("tests=%0d errors=%0d", test, error);
        $finish;
    end
endmodule
            
        
        
        
        
        
        
        
          
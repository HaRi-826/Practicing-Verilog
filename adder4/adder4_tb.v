`timescale 1ns/1ps

module adder4_tb();
    
    reg [3:0] a,b;
    wire [4:0] sum;
    integer error;
    
    adder4 dut(.a(a),.b(b),.sum(sum));
    
    task check;
        input [3:0] in0,in1;
        input [4:0] expected;
        
        begin
            a=in0;
            b=in1;
            #10;
            
            if (sum !== expected) begin
                error = error +1;
                $display("Fail t=%0d y=%0d expected=%0d",$time, sum, expected);
                end
            else
                $display("Pass t=%0d y=%0d",$time,sum);
            end
    endtask
    
    initial begin
            error = 0;
            check(0,0,0);
            check(5,6,11);
            check(9,7,16);
            check(15,15,30);
            
            if (error == 0) 
                $display("ALL TESTS PASSED");
            else             
                $display("%0d TEST(S) FAILED", error);
        $finish;  
        end
endmodule       
                
                
                
                
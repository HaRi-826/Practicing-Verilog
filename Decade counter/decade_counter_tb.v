`timescale 1ns/1ps

module decade_counter_tb();
    reg clk,rst,en;
    wire [3:0] count;
    
    integer error = 0,i;
    
    decade_counter dut (.clk(clk),.en(en),.rst(rst),.count(count));
    
    initial clk = 0;
    always #5 clk=~clk;
    
    
    task check;
        input [3:0] expected;
        
        begin
            if (count !== expected) begin
                error = error + 1;
                $display("FAIL t=%0d count=%0d expected=%0d",$time,count,expected);
            end
            else
                $display("PASS t=%0d count=%0d expected=%0d",$time,count,expected);
            end
 
    endtask
    
    initial begin
        $dumpfile("decade_counter.vcd");
        $dumpvars(0, decade_counter_tb);
        
        // we are checking if the reset is working properly
        rst=1;
        en=1;  // counter counts only when en = 1 otherwise it remains at the current value
        
        // the counter updates in the +ve edge so we check it in the -ve edge (error prevention)
        
        @(negedge clk);
            check(0);
            rst = 0;
        
        //rst=0 i.e the ocunter start from begenning, the code below checks every possible state   
        for (i=1 ; i<=10 ; i=i+1) begin
            @(negedge clk);
            check(i%10);
        end
        
        
        // we need to see if en=0 the value is being held
        repeat (5) begin              // we use this instead of the loop to repeat stuff
            @(negedge clk);
            // value of the counter will be 5 rn 
        end
        
        check(5); //checks if the counter is 5
        
        en=0;
        
        repeat (3) begin
            @(negedge clk); 
            check(5);
        end
        
        check(5);    // checks if the value is still 5
        
        rst=1;
        @(negedge clk);
            check(0);
        
        if (error == 0)
            $display("ALL TESTS PASSED");
        else
            $display("%0d TEST(S) FAILED", error);
              
        $finish;
    end
    
endmodule            
                
 
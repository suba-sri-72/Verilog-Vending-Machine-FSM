
module vending_machine_tb;

reg clk, rst;
reg [1:0] coin;
wire dispense;

vending_machine dut(clk, rst, coin, dispense);

always #5 clk = ~clk;

initial begin
    clk = 0;
    rst = 1;
    coin = 2'b00;

    #12 rst = 0;

    // 5 + 10 = 15
    #4  coin = 2'b01;
    #10 coin = 2'b10;
    #10 coin = 2'b00;

    // 10 + 5 = 15
    #10 coin = 2'b10;
    #10 coin = 2'b01;
    #10 coin = 2'b00;

    // 10 + 10 = 20
    #10 coin = 2'b10;
    #10 coin = 2'b10;
    #10 coin = 2'b00;

    // 5 + 5 + 5 = 15
    #10 coin = 2'b01;
    #10 coin = 2'b01;
    #10 coin = 2'b01;
    #10 coin = 2'b00;

    // 5 + 15 = 20
    #10 coin = 2'b01;
    #10 coin = 2'b11;
    #10 coin = 2'b00;

    #30 $finish;
end

initial begin
    $monitor("t=%0t rst=%b coin=%b state=%d nextstate=%d dispense=%b",
             $time, rst, coin, dut.state, dut.nextstate, dispense);
end

endmodule


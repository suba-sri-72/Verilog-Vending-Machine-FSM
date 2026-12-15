/*
module vending_machine(input clk,rst,input [1:0]coin,output dispense);
reg [2:0]state,nextstate;
parameter s0=3'b000,s5=3'b001,s10=3'b010,s15=3'b011,s20=3'b100;
always@(posedge clk)begin
	if(rst)
		state<= s0;
	else
		state<= nextstate;
end
always@(*)begin
	case(state)
		s0:
	       	begin
			case(coin)
				2'b01:nextstate=s5;
				2'b10:nextstate=s10;
				2'b11:nextstate=s15;
				default: nextstate=s0;
			endcase
		end
		s5:
		begin
			case(coin)
				2'b01:nextstate=s10;
				2'b10:nextstate=s15;
				2'b11:nextstate=s20;
				default: nextstate=s5;
			endcase
		end
		s10:
		begin
			case(coin)
				2'b01:nextstate=s15;
				2'b10:nextstate=s20;
				2'b11:nextstate=s0;
				default:nextstate=s10;
			endcase
		end

		//dispense state
		s15: nextstate=s0;
		s20: nextstate=s0;
		default:nextstate=s0;
	endcase
end
assign dispense =(state==s15)||(state==s20);
endmodule
*/


module vending_machine(
    input clk,
    input rst,
    input [1:0] coin,
    output dispense
);

reg [2:0] state, nextstate;

parameter s0  = 3'b000,
          s5  = 3'b001,
          s10 = 3'b010,
          s15 = 3'b011,
          s20 = 3'b100;

// Sequential block
always @(posedge clk) begin
    if (rst)
        state <= s0;
    else
        state <= nextstate;
end

// Combinational block
always @(*) begin

    nextstate = state;

    case(state)

        s0: begin
            if (coin == 2'b01)
                nextstate = s5;
            else if (coin == 2'b10)
                nextstate = s10;
            else if (coin == 2'b11)
                nextstate = s15;
        end

        s5: begin
            if (coin == 2'b01)
                nextstate = s10;
            else if (coin == 2'b10)
                nextstate = s15;
            else if (coin == 2'b11)
                nextstate = s20;
        end

        s10: begin
            if (coin == 2'b01)
                nextstate = s15;
            else if (coin == 2'b10)
                nextstate = s20;
            else if (coin == 2'b11)
                nextstate = s0;
        end

        s15: nextstate = s0;

        s20: nextstate = s0;

        default: nextstate = s0;

    endcase
end

// Output logic
assign dispense = (state == s15) || (state == s20);

endmodule

	





	module PC_RX(
	input [7:0] data_in,
	input clk,receive,end_receiving,reset,e_t,s,
	output reg [7:0] data_display,
	output reg end_transmission,send
	);
	reg new_clk;
	reg [26:0] clk_div;
	integer i;
	initial begin
	data_display=8'b00000000;
	new_clk=0;
	clk_div=0;
	send=0;
	end_transmission=0;
	end
	always@(posedge clk)begin
	if(clk_div == 27'd5)begin
	clk_div <= 0;
	new_clk <= ~new_clk; 
	end
	else begin
	clk_div=clk_div+1;
	end
	end
	
	always@(posedge new_clk)begin
	end_transmission<=e_t;
	send<=s;
	if(reset)begin
	data_display<=8'b00000000;
	end
	
	else begin
	if(receive) begin
	if(end_receiving==0)begin
	for(i=0;i<=7;i=i+1)begin
	data_display[i]<=data_in[i];
	end
	end
	end
	end
	end
	endmodule
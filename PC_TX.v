module PC_TX(
input [7:0] data,
input clk,send,end_transmission,reset,e_r,r,
output reg [7:0] d_out,
output reg end_receiving,receive,rst,f
);
reg [7:0] org_data;
reg new_clk;
reg [26:0] clk_div;
integer i;
initial begin
org_data<=data;
new_clk=0;
f<=1;
clk_div=0;
rst=0;
receive=0;
end_receiving=0;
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
end_receiving<=e_r;
receive<=r;
if(reset)begin
d_out<=org_data;
rst<=reset;
end

else begin
if(send) begin
if(end_transmission==0) begin
for(i=0;i<=7;i=i+1)begin
d_out[i]<=data[i];
end
end
end
end
end
endmodule

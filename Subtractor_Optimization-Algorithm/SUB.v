module SUB #(parameter width =4)(
input  wire [width-1:0] A,
input  wire [width-1:0] B,
output wire [width-1:0] SUB,
output wire             carry
);
wire [width-1:0] B_comp;
assign B_comp = ~B;
// Two’s Complement
CLA #(.width(width)) CLA_Comp (
.A(A),
.B(B_comp),
.cin(1'b1),
.Sum(SUB),
.carry(carry)
); 
endmodule
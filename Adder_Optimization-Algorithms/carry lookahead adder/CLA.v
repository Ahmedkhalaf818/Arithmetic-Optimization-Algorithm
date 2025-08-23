module CLA #(parameter width =4)(
input  wire [width-1:0] A,
input  wire [width-1:0] B,
input  wire             cin,
output wire [width-1:0] Sum,
output wire             carry
);

wire [width-1:0] G; // generate carry
wire [width-1:0] P; // propagate carry
wire [width:0] C;

assign G = A & B;
assign P = A ^ B;

assign C[0] = cin;
genvar i;

generate 
for(i=0 ; i < width ;i = i + 1 )begin
    assign C[i+1] = G[i] | (P[i] & C[i]);
    assign Sum [i] = P[i] ^ C[i];
    
end
endgenerate
assign carry = C[width];


endmodule
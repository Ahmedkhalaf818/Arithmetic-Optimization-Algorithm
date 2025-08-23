module Booth #(parameter N = 3 ,L=3)(
    input  wire  CLK,
    input  wire  RST_n,
    //input  wire  enable,
    input  wire signed [N-1:0]    M,
    input  wire signed [L-1:0]    Q,
    output reg  signed [N+L-1:0]  out
);
// current state 
reg signed [N:0] ACC;
reg signed q1_reg;
reg [L-1:0] counter ;
reg  signed [L-1:0]    q_reg;
reg  signed [N:0]    m_reg;
// next state 
reg signed [N:0] ACC_after;
reg signed [N:0] ACC_next;
reg signed q1_next;
reg  [L-1:0] counter_next ;
reg  signed [L-1:0]    q_next;
reg  signed [N+L-1:0]  out_next;
// next state
always @ (*) begin
    ACC_after = ACC;
    ACC_next = ACC;
    q1_next = q1_reg;
    q_next = q_reg;
    counter_next = counter;
    out_next = out;
    if (counter == 0) begin
    ACC_after = 0;
    ACC_next = 0;
    q1_next = 0;
    q_next = Q;
    counter_next = L;
    out_next = out;
    end
    else begin
    case ({q_reg[0],q1_reg})
    2'b01: begin ACC_after = ACC + m_reg ; end
    2'b10: begin ACC_after = ACC + (~m_reg) + 1 ; end
    default : begin ACC_after = ACC; end
    endcase
    {ACC_next,q_next,q1_next} ={ACC_after[N],ACC_after, q_reg, q1_reg} >>> 1;
    if (counter == 1) begin
        out_next = {ACC_next[N-1:0],q_next};
        counter_next = 0;
    end
    else begin
    counter_next = counter - 1;
    end
    end
end

always @(posedge CLK or negedge RST_n) begin
    if (~RST_n) begin
        ACC <= 0;
        q1_reg <=0;
        m_reg <=0;
        q_reg <= 0;
        counter <= 0;
        out <= 0;
    end
    else begin
            ACC   <= ACC_next;
            q_reg <= q_next;
            q1_reg    <= q1_next;
            counter   <= counter_next;
            out   <= out_next;

            if (counter == 0) begin
                m_reg <= M;
            end
    end

end




endmodule
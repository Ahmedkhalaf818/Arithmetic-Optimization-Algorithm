`timescale 1ns / 1ps
module Booth_TB();
parameter N = 8;
parameter L = 5;
parameter test_cases =1000;
      reg  CLK;
      reg  RST_n;
      //reg enable;
      reg signed [N-1:0]    M;
      reg signed [L-1:0]    Q;
      wire signed [N+L-1:0]  out;

// Module instantiation
Booth #(.N(N),.L(L)) DUT_Booth (
.CLK(CLK),
.RST_n(RST_n),
.M(M),
.Q(Q),
.out(out)
);
localparam period =10;

integer i;
initial  
begin
  initialize();
  reset();
      for (i = 0 ; i <test_cases ; i = i + 1 ) begin
        do_operation_and_check ($random , $random);
        check_out(i+1);
    end
    $stop;
end
task initialize;
begin
  CLK = 1'b0;
  M ='d0;
  Q ='d0;
  //enable = 1'b1;
end
endtask
task reset;
begin
  RST_n = 1'b0;
  #(period);
  RST_n = 1'b1;
end
endtask
task do_operation_and_check;
  input signed [N-1:0]                A_task;
  input  signed [L-1:0]                B_task;
  begin
    M =A_task;
    Q =B_task;
    #(period * L);
  end
endtask
task check_out;
  input  [test_cases-1:0]           num_test;
  reg   signed [N+L:0]                MUL_task;
begin
  
    MUL_task = M * Q;
    #(period);
    if ((MUL_task == out)) begin
    $display ("test %0d  is SUCCESS  : A = %0d   ,B = %0d ,Mul = %0d",num_test,M,Q,out);
    end
    else begin
        $display ("test %0d is FAILED  : A = %0d   ,B = %0d ,mul = %0d",num_test,M,Q,out);
    end
  end
endtask
always #(period / 2) CLK = ~CLK;
endmodule
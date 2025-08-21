`timescale 1ns / 1ps
module SUB_TB();
parameter width = 16;
parameter test_cases =100;
  reg  [width-1:0] A;
  reg  [width-1:0] B;
  wire [width-1:0] SUB;
  wire             carry;

// Module instantiation
SUB #(.width(width)) DUT_SUB (
.A(A),
.B(B),
.SUB(SUB),
.carry(carry)
);
integer i;
initial  
begin
    for (i = 0 ; i <test_cases ; i = i + 1 ) begin
        do_operation_and_check ($random , $random,i+1);
    end
end

task do_operation_and_check;
  input  [width-1:0]                A_task;
  input  [width-1:0]                B_task;
  input  [test_cases-1:0]           num_test;
  reg    [width-1:0]                SUB_task;
  reg                               carry_task;
  begin
    A =A_task;
    B =B_task;
  #10;
  {carry_task,SUB_task} =A_task - B_task;
  if ((SUB_task == SUB) || (carry_task == carry)) begin
    $display ("test %0d  is SUCCESS  : A = %0d   ,B = %0d ,SUB = %0d   ,carry = %0d",num_test,A_task,B_task,SUB,carry);
  end
  else begin
        $display ("test %0d is FAILED  : A = %0d   ,B = %0d ,SUB = %0d   ,carry = %0d",num_test,A_task,B_task,SUB,carry);
  end
  end
endtask
endmodule
`timescale 1ns / 1ps
module CLA_TB();
parameter width = 16;
parameter test_cases =100;
  reg  [width-1:0] A;
  reg  [width-1:0] B;
  reg              cin;
  wire [width-1:0] Sum;
  wire             carry;

// Module instantiation
CLA #(.width(width)) DUT_CLA (
.A(A),
.B(B),
.cin(cin),
.Sum(Sum),
.carry(carry)
);
integer i;
initial  
begin
    for (i = 0 ; i <test_cases ; i = i + 1 ) begin
        do_operation_and_check ($random , $random,$random,i+1);
    end
end

task do_operation_and_check;
  input  [width-1:0]                A_task;
  input  [width-1:0]                B_task;
  input                             cin_task;
  input  [test_cases-1:0]           num_test;
  reg    [width-1:0]                Sum_task;
  reg                               carry_task;
  begin
    A =A_task;
    B =B_task;
    cin =cin_task;
  #10;
  {carry_task,Sum_task} =A_task + B_task + cin_task;
  if ((Sum_task == Sum) || (carry_task == carry)) begin
    $display ("test %0d  is SUCCESS  : A = %0d   ,B = %0d   ,cin = %0d   ,Sum = %0d   ,carry = %0d",num_test,A_task,B_task,cin_task,Sum,carry);
  end
  else begin
        $display ("test %0d is FAILED  : A = %0d   ,B = %0d   ,cin = %0d   ,Sum = %0d   ,carry = %0d",num_test,A_task,B_task,cin_task,Sum,carry);
  end
  end
endtask
endmodule
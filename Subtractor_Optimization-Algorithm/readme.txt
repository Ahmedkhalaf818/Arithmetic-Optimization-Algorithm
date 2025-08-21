# Subtractor Module

The Subtractor is implemented using the principle:

		A−B=A+(~B+1)

which means subtraction is achieved by reusing the Adder.

Instead of writing a separate subtraction logic, the Subtractor module internally instantiates the Adder module.

B is first converted to its two’s complement (~B).

Then the existing Adder is used to compute the final result.

# Important Notes

Dependency: Before compiling the Subtractor, ensure that the Adder module is already compiled and available in your project. The Adder module can be found in a separate folder named ADDER_Optimization-Algorithms

Design Reuse: This approach avoids duplication and ensures a single verified adder design is leveraged for both addition and subtraction.

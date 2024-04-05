# ALU Division

## Introduction

ALU Division is a small example of a complete Bathtub environment.
This example is included in the DVCon U.S. 2024 paper, “Gherkin Implementation in SystemVerilog Brings Agile Behavior-Driven Development to UVM.”
The paper contains:
* The ALU Division Gherkin feature file
* Two step definitions
* The Bathtub UVM test

This sample environment contains just enough testbench to validate that the code samples in the paper are functional.
Still, this example may be instructive.


## EDA Playground

This complete example is available as an [EDA Playground](https://edaplalyground.com/) at [bathtub_test_paper](https://edaplayground.com/x/Prp5).
It is open freely for viewing, but registration is required to run it.

Most the files from EDA Playground have been downloaded and committed to the GitHub repository here: <https://github.com/williaml33moore/bathtub/tree/main/examples/alu_division>.
EDA Playground downloads the entire playground--input and output files--in a single directory called `results`.
The entire `results` directory (minus a few unnecessary files) is committed in the repository for simplicity.
We do _not_ recommend storing everything in a single directory like this on an actual ASIC project.


## Gherkin Feature File

The Bathtub flow begins with a Gherkin Feature File.
Presumably teammates gather to discuss the behavior of a new feature, and formulate their findings in a plain text file like this.
The ALU Division feature file is [alu_division.feature](https://github.com/williaml33moore/bathtub/blob/main/examples/alu_division/result/alu_division.feature):

```Gherkin
# This Gherkin feature file's name is alu_division.feature

Feature: Arithmetic Logic Unit division operations

    The arithmetic logic unit performs integer division.

    Scenario: In integer division, the remainder is discarded
        Given operand A is 15 and operand B is 4
        When the ALU performs the division operation
        Then the result should be 3
        And the DIV_BY_ZERO flag should be clear

    Scenario: Attempting to divide by zero results in an error
        Given operand A is 10 and operand B is 0
        When the ALU performs the division operation
        Then the DIV_BY_ZERO flag should be raised
```

It's a complete, but very small sample that illustrates only the basics of the Gherkin language.

Comments begin with _#_. 
This comment helpfully demonstrates the convention that feature filenames end with the suffix “.feature.”

The _Feature:_ line provides a title for the high-level feature. 
A feature file can have only one _Feature:_ keyword.

The block following _Feature:_ is free-form text for documentation purposes.
It can span multiple lines.

A _Scenario:_ is a concrete example of a discrete behavior, comprised of steps.
The text is a description for documentation purposes.

The _Given_ step is declarative and sets up this division’s operands.

The _When_ step indicates the procedural operation being tested.

The _Then_ step asserts the expected outcome.
It is traditional to use the auxiliary verb “should” in Gherkin _Then_ steps (“should be clear”) but it carries the same meaning as stronger verbs like “must” or “shall” in that it is considered an error if the assertion fails.

_And_ is an alias for the preceding keyword that makes the scenario more readable than repeating the keyword _Then_.
Gherkin has additional syntactic sugar step keywords _But_ and _*_; the asterisk allows the user to create bullet lists of steps.
Scenarios may have any number of _Given_, _When_, _Then_, _And_, _But_, and _*_ steps in any combination.

The second scenario is an error case.
Note that some lines are common between the two scenarios, differing only in literal values, illustrating that steps can be parameterized and reused across behaviors.

Leading and trailing whitespace is insignificant, but the prevailing convention is to indent keyword lines consistently.

Gherkin syntax consists solely of the keywords at the beginning of each line.
The text following each keyword is arbitrary, not subject to any syntactic or grammatical requirements.


## RTL Design

The feature file describes what our RTL should do.
The RTL file is [design.sv](https://github.com/williaml33moore/bathtub/blob/main/examples/alu_division/result/design.sv).
This is very simple Verilog code for a combinational arithmetic logic unit that can add, subtract, multiply, and divide two 16-bit integers.
It's not intended to be synthesizable; it only needs to satisfy our sample feature file.
The file contains a Verilog interface and a module.

### Interface

Here is the interface:
```Verilog
interface alu_if ();

  logic[15:0] operand_a;
  logic[15:0] operand_b;
  logic[3:0] operation;
  logic[31:0] result;
  logic[31:0] status;

    modport dut (
    input operand_a,
    input operand_b,
    input operation,
    output result,
    output status
    );

    modport driver (
    output operand_a,
    output operand_b,
    output operation,
    input result,
    input status
    );

    modport monitor (
    input operand_a,
    input operand_b,
    input operation,
    input result,
    input status
    );
endinterface : alu_if
```

This interface has modports for the DUT, the testbench driver, and a testbench monitor.
This example doesn't have a monitor, but the modport is included for symmetry.

The DUT's interface is:

`logic[15:0] operand_a`: \
Input operand A

`logic[15:0] operand_b`: \
Input operand B

`logic[3:0] operation`: \
Input opcode (0 = add, 1 = subtract, 2 = multiply, 3 = divide)

`logic[31:0] result`: \
Output result

`logic[31:0] status`: \
Outpus status flags (bit[0] = OKAY, bit[2] = DIV_BY_ZERO error, bit[2] = invalid opcode error)


### Module
Here is the module:
```Verilog
module alu (alu_if i);

  localparam logic[3:0]
  OP_ADD = 0,
  OP_SUBTRACT = 1,
  OP_MULTIPLY = 2,
  OP_DIVIDE = 3;
  
  localparam int unsigned
  	STATUS_OKAY = 0,
  	STATUS_DIV_BY_ZERO = 1,
    STATUS_OP_ERR = 2;
  
  always_comb begin
    i.dut.result = 0;
    i.dut.status = 0;
    case (i.dut.operation)
      OP_ADD : begin
        i.dut.result = i.dut.operand_a + i.dut.operand_b;
   		i.dut.status[STATUS_OKAY] = 1;
      end
      
      OP_SUBTRACT : begin
        i.dut.result = i.dut.operand_a - i.dut.operand_b;
   		i.dut.status[STATUS_OKAY] = 1;
      end
      
      OP_MULTIPLY : begin
        i.dut.result = i.dut.operand_a * i.dut.operand_b;
   		i.dut.status[STATUS_OKAY] = 1;
      end
      
      OP_DIVIDE : begin
        if (i.dut.operand_b != 0) begin
          i.dut.result = i.dut.operand_a / i.dut.operand_b;
   		  i.dut.status[STATUS_OKAY] = 1;
        end
        else begin
          i.dut.result = 0;
          i.dut.status[STATUS_DIV_BY_ZERO] = 1;
        end
      end
      
      default : begin

        i.dut.result = -1;
        i.dut.status[STATUS_OP_ERR] = 1;
      end
        
    endcase
  end
endmodule : alu
```

It's simple combinational logic that continuously outputs an arithmetic result and status based on the operand and opcode inputs.

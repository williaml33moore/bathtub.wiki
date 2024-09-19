# Step Definition Macros

User step definition classes can and should use the Bathtub step definition macros.
There are two types of macros: step definition interface implementation macros, and step parameter macros.

## Step Definition Interface Implementation Macros

Step definition classes must directly or indirectly subclass `uvm_sequence_base`, and they must directly or indirectly implement interface class `step_definition_interface`.
The step definition interface implementation macros automatically implement all the required methods from the interface class.
They are:
* `` `Given() ``
* `` `When() ``
* `` `Then() ``
* `` `virtual_step_definition() ``

Put one of these macros immediately after the step definition class declaration.
For example:
```sv
class user_step_definition extends uvm_pkg::uvm_sequence implements bathtub_pkg::step_definition_interface;
	`When("the step definition prints 'Hello, World!'")

	`uvm_object_utils(user_step_definition)

	function new (string name="user_step_definition");
		super.new(name);
	endfunction

	virtual task body();
		`uvm_info("WHEN", "Hello, World!", UVM_NONE)
	endtask
endclass
```
Choose `` `Given() ``, `` `When() ``, or `` `Then() `` for concrete step definition classes.
Use `` `virtual_step_definition() `` for virtual--i.e., abstract--step definition base classes.
You can also use `` `virtual_step_definition() `` for concrete classes that you do not want to store in the resource database or match with step strings.
A concrete class that subclasses a virtual base class should use one of the concrete macros, effectively overriding the virtual macro.

Here is an example of an inheritance hierarchy of different types of classes:
```sv
// Regular sequence base class; not a step definition
virtual class base_sequence extends uvm_sequence#();
    `uvm_object_utils(base_sequence)

    function new (string name="base_sequence");
        super.new(name);
    endfunction

    virtual task body();
        `uvm_info("BODY", "This is useful.", UVM_NONE)
    endtask
endclass

// Virtual step definition base class implements the step definition interface
virtual class virtual_base_step_definition extends base_vseq implements bathtub_pkg::step_definition_interface;
    `virtual_step_definition("Base class for step definitions")

    `uvm_object_utils(virtual_base_step_definition)

    function new (string name="virtual_base_step_definition");
        super.new(name);
    endfunction
endclass

// Concrete step definition class inherits from the superclasses
class concrete_step_definition extends virtual_base_step_definition;
    `Given("a concrete step definition that does something useful")

    `uvm_object_utils(concrete_step_definition)

    function new (string name="concrete_step_definition");
        super.new(name);
    endfunction
endclass
```
The macros' string argument becomes the step definition's expression.
It is a static attribute of the step definition.
When Bathtub runs the feature file steps, it looks for a step definition whose expression matches the Gherkin step text.
The expression could be a POSIX regular expression surrounded by slashes ("/"), or a SystemVerilog format string with conversion specifiers like `%d` and `%s`.
If the expression has neither regular expression syntax nor SystemVerilog conversion specifiers, then the expression must match the step text exactly.
The step keyword "Given," "When," "Then", "And," "But," or "*" is not part of the expression matching.
For purposes of matching, tt doesn't matter which keyword is used in the step definition, or which keyword is used in the Gherkin file; the keyword is ignored.

The conversion specifiers in the expression are a subset of those accepted by the SystemVerilog `$sscanf()` function.

| Conversion Specifiers | Description |
| :-------------------- | :---------- |
| `%b`, `%o`, `%d`, `%h`, `%x` | Integer numbers in a variety of bases. |
| `%f`, `%e`, `%g` | Real numbers. |
| `%s`, `%c` | Strings and single characters, respectively. |

Strings and single characters cannot contain whitespace because `$sscanf()` treats its input strings as whitespace-delimited tokens.

## Step Parameter Macros

Step definitions can be parameterized so that a single definition can match step text strings with a variety of values.
Parameters are defined by SystemVerilog format specification escape sequences in the expression.

[Do not edit anything below this line; it is automatically generated and will get overwritten.]: #
			   		
| Name | Description |
| :--- | :---------- |
| [`` `define Given ``](#define-given) | Given. |
| [`` `define When ``](#define-when) | When. |
| [`` `define Then ``](#define-then) | Then. |
| [`` `define virtual_step_definition ``](#define-virtual_step_definition) | Declares the step definition as virtual. |
| [`` `define step_parameter_get_args_begin ``](#define-step_parameter_get_args_begin) | Begins args. |
| [`` `define step_parameter_get_arg_object ``](#define-step_parameter_get_arg_object) | Arg macro. |
| [`` `define step_parameter_get_arg_as ``](#define-step_parameter_get_arg_as) | Arg macro. |
| [`` `define step_parameter_get_next_arg_object ``](#define-step_parameter_get_next_arg_object) | Arg macro. |
| [`` `define step_parameter_get_next_arg_as ``](#define-step_parameter_get_next_arg_as) | Arg macro. |
| [`` `define step_parameter_num_args ``](#define-step_parameter_num_args) | Arg macro. |
| [`` `define step_parameter_get_args_end ``](#define-step_parameter_get_args_end) | Arg macro. |

## `` `define Given ``
```sv
`define Given(e)
```

Given.

Given.


## `` `define When ``
```sv
`define When(e)
```

When.

When.


## `` `define Then ``
```sv
`define Then(e)
```

Then.

Then.


## `` `define virtual_step_definition ``
```sv
`define virtual_step_definition(e)
```

Declares the step definition as virtual.

Declares the step definition as virtual.

## `` `define step_parameter_get_args_begin ``
```sv
`define step_parameter_get_args_begin(f=(get_step_static_attributes().get_expression()))
```

Begins args.

Begins args.

## `` `define step_parameter_get_arg_object ``
```sv
`define step_parameter_get_arg_object(i)
```

Arg macro.

Arg macro.

## `` `define step_parameter_get_arg_as ``
```sv
`define step_parameter_get_arg_as(i, t)
```

Arg macro.

Arg macro.

## `` `define step_parameter_get_next_arg_object ``
```sv
`define step_parameter_get_next_arg_object
```

Arg macro.

Arg macro.

## `` `define step_parameter_get_next_arg_as ``
```sv
`define step_parameter_get_next_arg_as(t)
```

Arg macro.

Arg macro.

## `` `define step_parameter_num_args ``
```sv
`define step_parameter_num_args
```

Arg macro.

Arg macro.

## `` `define step_parameter_get_args_end ``
```sv
`define step_parameter_get_args_end
```

Arg macro.

Arg macro.


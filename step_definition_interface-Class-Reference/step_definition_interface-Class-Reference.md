# step_definition_interface

[Do not edit anything below this line; it is automatically generated and will get overwritten.]: #
			   		
| Name | Description |
| :--- | :---------- |
| [`Class step_definition_interface`](#Class-step_definition_interface) | Interface class for the user's step definition classes. |

## `Class step_definition_interface`
```sv
interface class step_definition_interface;
```

Interface class for the user's step definition classes.

In order for Bathtub to run Gherkin feature files, every step in the feature file needs to be implemented by a user-created step definition class.
Every step definition class must meet two criteria:
1. It must extend the `uvm_pkg::uvm_sequence_base` class directly or indirectly.
2. It must implement the `bathtub_pkg::step_definition_interface` class directly or indirectly.

When a class is declared as a `step_definition_interface`, it must implement all its interface methods.
This is easily accomplished automatically if the step definition class includes one of the Bathtub step definition macros:
* `Given()
* `When()
* `Then()
* `virtual_step_definition()

All of these macros expand into implementations of the required `step_definition_interface` methods.

```mermaid
---
title: Class Diagram
---
classDiagram
    namespace bathtub_pkg{
        class user_step_definition{
            %% +__step_static_attributes : step_static_attributes_interface$
            %% +__step_attributes : step_attributes_interface
        }
        class step_definition_interface{
            <<interface>>
            +get_step_attributes() : step_attributes_interface
            +set_step_attributes(step_attributes_interface step_attributes) : void
            +get_step_static_attributes() : step_static_attributes_interface
            +get_current_test_sequence() : test_sequence_interface
            +set_current_test_sequence(test_sequence_interface seq) : void
            +get_current_feature_sequence() : feature_sequence_interface
            +set_current_feature_sequence(feature_sequence_interface seq) : void
            +get_current_rule_sequence() : rule_sequence_interface
            +set_current_rule_sequence(rule_sequence_interface seq) : void
            +get_current_scenario_sequence() : scenario_sequence_interface
            +set_current_scenario_sequence(scenario_sequence_interface seq) : void
        }
        class step_nature{
            step_keyword_t : keyword
	        expression : string
	        regexp : string
	        step_obj :  uvm_object_wrapper
        	step_obj_name :  string
        }
        class step_nurture{
            +runtime_keyword : string
            +text : string
            +argument : gherkin_pkg::step_argument
	        +static_attributes : step_static_attributes_interface
	        +current_test_seq : test_sequence_interface
	        +current_feature_seq : feature_sequence_interface
	        +current_rule_seq : rule_sequence_interface
	        +current_scenario_seq : scenario_sequence_interface
        }
        class step_static_attributes_interface{
            <<interface>>
        	+set_keyword(step_keyword_t keyword) : void
            +get_keyword() : step_keyword_t
            +set_regexp(string regexp) : void
            +get_regexp() : string
            +get_expression() : string
            +set_expression(string expression) : void
            +get_step_obj() : uvm_object_wrapper
            +set_step_obj(uvm_object_wrapper step_obj) : void
            +get_step_obj_name() : string
            +print_attributes(uvm_verbosity verbosity) : void
        }
        class step_attributes_interface{
            <<interface>>
            +get_runtime_keyword() : string
            +set_runtime_keyword(string runtime_keyword) : void
            +get_text() : string
            +set_text(string step_text) : void
            +get_argument() : gherkin_pkg::step_argument
            +set_argument(gherkin_pkg::step_argument step_argument) : void
            +get_static_attributes() : step_static_attributes_interface
            +set_static_attributes(step_static_attributes_interface static_attributes) : void
            +get_format() : string
            +get_static_keyword() : step_keyword_t
            +get_expression() : string
            +get_regexp() : string
            +get_step_obj() : uvm_object_wrapper
            +get_step_obj_name() : string
            +get_current_test_sequence() : test_sequence_interface
            +set_current_test_sequence(test_sequence_interface seq) : void
            +get_current_feature_sequence() : feature_sequence_interface
            +set_current_feature_sequence(feature_sequence_interface seq) : void
            +get_current_rule_sequence() : rule_sequence_interface
            +set_current_rule_sequence(rule_sequence_interface seq) : void
            +get_current_scenario_sequence() : scenario_sequence_interface
            +set_current_scenario_sequence(scenario_sequence_interface seq) : void
            +print_attributes(uvm_verbosity verbosity) : void
        }
        class pool_provider_interface{
            <<interface>>
            +get_shortint_pool() : uvm_pool#(string, shortint)
            +get_int_pool() : uvm_pool#(string, int)
            +get_longint_pool() : uvm_pool#(string, longint)
            +get_byte_pool() : uvm_pool#(string, byte)
            +get_integer_pool()	: uvm_pool#(string, integer)
            +get_time_pool() : uvm_pool#(string, time) 
            +get_real_pool() :	uvm_pool#(string, real)
            +get_shortreal_pool() : uvm_pool#(string, shortreal) 
            +get_realtime_pool() : uvm_pool#(string, realtime)
            +get_string_pool() : uvm_pool#(string, string)
            +get_uvm_object_pool() : uvm_pool#(string, uvm_object)
        }
        class pool_provider{
            +shortint_pool : uvm_pool#(string, shortint)
            +int_pool : uvm_pool#(string, int)
            +longint_pool : uvm_pool#(string, longint)
            +byte_pool : uvm_pool#(string, byte)
            +integer_pool	: uvm_pool#(string, integer)
            +time_pool : uvm_pool#(string, time) 
            +real_pool :	uvm_pool#(string, real)
            +hortreal_pool : uvm_pool#(string, shortreal) 
            +realtime_pool : uvm_pool#(string, realtime)
            +string_pool : uvm_pool#(string, string)
            +uvm_object_pool : uvm_pool#(string, uvm_object)
        }
        class test_sequence
        class feature_sequence
        class rule_sequence
        class scenario_sequence
        class test_sequence_interface{
            <<interface>>
        }
        class feature_sequence_interface{
            <<interface>>
        }
        class rule_sequence_interface{
            <<interface>>
        }
        class scenario_sequence_interface{
            <<interface>>
        }
        class context_sequence
    }
    namespace uvm_pkg{
        class uvm_pool
        class uvm_sequence
        %% class uvm_object
    }
    user_step_definition ..|> step_definition_interface
    user_step_definition *-- step_nature
    user_step_definition --> step_nurture
    user_step_definition --|> uvm_sequence

    %% step_nature --|> uvm_object
    step_nature ..|> step_static_attributes_interface

    %% step_nurture --|> uvm_object
    step_nurture ..|> step_attributes_interface
    step_nurture --> test_sequence
    step_nurture --> feature_sequence
    step_nurture --> rule_sequence
    step_nurture --> scenario_sequence

    test_sequence --|> context_sequence
    test_sequence ..|> test_sequence_interface

    feature_sequence --|> context_sequence
    feature_sequence ..|> feature_sequence_interface

    rule_sequence --|> context_sequence
    rule_sequence ..|> rule_sequence_interface

    scenario_sequence --|> context_sequence
    scenario_sequence ..|> scenario_sequence_interface

    test_sequence_interface --|> pool_provider_interface
    feature_sequence_interface --|> pool_provider_interface
    rule_sequence_interface --|> pool_provider_interface
    scenario_sequence_interface --|> pool_provider_interface

    context_sequence --> pool_provider
    context_sequence ..|> pool_provider_interface

    pool_provider ..|> pool_provider_interface
    pool_provider "1" *-- "11" uvm_pool

    uvm_sequence --|> uvm_sequence_base

    note for user_step_definition "Contains a `Given(), `When(), or `Then() macro"
    style user_step_definition fill:#0ff
```



# bathtub
[Do not edit anything below this line; it is automatically generated and will get overwritten.]: #

			   		
| Name | Description |
| :--- | :---------- |
| [`new`](#new) | Constructor. |
| [`configure`](#configure) | Configures how the Bathtub object runs its sequences. |
| [`run_test`](#run_test) | Run the Bathtub test. |
| [`get_plusarg_opts`](#get_plusarg_opts) | Gets the plusarg options object. |
| [`get_feature_files`](#get_feature_files) | Gets the list of feature files. |
| [`concat_feature_files`](#concat_feature_files) | Concatenates strings to the end of the internal list of feature files to run. |
| [`push_back_feature_file`](#push_back_feature_file) | Pushes a single string to the end of the internal list of feature files to run. |
| [`set_report_object`](#set_report_object) | Sets the Bathtub object's report object. |
| [`get_report_object`](#get_report_object) | docstring |
| [`get_sequencer`](#get_sequencer) | docstring |
| [`get_sequence_priority`](#get_sequence_priority) | docstring |
| [`get_sequence_call_pre_post`](#get_sequence_call_pre_post) | docstring |
| [`get_dry_run`](#get_dry_run) | docstring |
| [`get_starting_scenario_number`](#get_starting_scenario_number) | docstring |
| [`get_stopping_scenario_number`](#get_stopping_scenario_number) | docstring |
| [`get_include_tags`](#get_include_tags) | docstring |
| [`get_exclude_tags`](#get_exclude_tags) | docstring |
| [`concat_undefined_steps`](#concat_undefined_steps) | docstring |

## `new`
```sv
function new(string name = "bathtub");
```

Constructor.

Initializes the Bathtub object with the given `name`.

## `configure`
```sv
virtual function void configure(
uvm_sequencer_base sequencer,
uvm_sequence_base parent_sequence = null,
int sequence_priority = 100,
bit sequence_call_pre_post = 1
);
```

Configures how the Bathtub object runs its sequences.

Parameters `sequencer`, `parent_sequence`, `sequence_priority`, and `sequence_call_pre_post` are all related to the respective arguments of `uvm_sequence_base::start()`.
These parameters all influence how Bathtub executes its context and step definition sequences.
Call this function before calling `run_test()`.

`sequencer` is the sequencer on which Bathtub will execute all its sequences.
This is the only required argument.

The Bathtub object creates its own context sequence called `current_test_seq`.
If `parent_sequence` is null, then `current_test_seq` is a root parent, otherwise it is a child of `parent_sequence`.

Bathtub assigns `sequence_priority` to all its sequences.

`sequence_call_pre_post` determines whether the sequences' `pre_body()` and `post_body()` tasks are called.

## `run_test`
```sv
virtual task run_test(uvm_phase phase);
```

Run the Bathtub test.

`run_test()` causes the Bathtub object to read the provided feature files and execute them on the configured sequencer.

This task is typically called from a UVM test or component's phase implementation method, such as `run_phase()`.
The `phase` argument is passed along from the phase method's parameter.
Be sure to call `configure()` prior to calling `run_test()`.

Typical usage:
```sv
class bathtub_test extends uvm_test;
    ...
    task run_phase(uvm_phase phase);
        phase.raise_objection(this);
        bathtub.configure(my_env.my_sequencer);
        bathtub.run_test(phase);
        phase.drop_objection(this);
    endtask
endclass
```
If Bathtub encounters any feature file steps that don't have step definitions registered in the resource database,
then before returning, `run_test()` outputs a step definition snippet for each of the steps in the log file and in a separate file called `bathtub_snippets.svh`.
The snippets can be used as the basis for actual step definitions.

## `get_plusarg_opts`
```sv
function plusarg_options get_plusarg_opts();
```

Gets the plusarg options object.

The plus arg options object contains values passed as `+bathtub_*` plusargs on the simulator command line.

## `get_feature_files`
```sv
function strings_t get_feature_files();
```

Gets the list of feature files.

`strings_t` is a typedef for `uvm_queue#(string)`.

## `concat_feature_files`
```sv
function void concat_feature_files(string files[$]);
```

Concatenates strings to the end of the internal list of feature files to run.

`files` is a queue of strings.
Each string should be a single filename or a whitespace-separated list of filenames for Gherkin feature files.

e.g.
```sv
bathtub.concat_feature_files('{"path/to/features/feature_A.feature"});
bathtub.concat_feature_files('{"path/to/features/feature_B.feature", "path/to/features/feature_C.feature"});
bathtub.concat_feature_files('{"path/to/features/feature_D.feature path/to/features/feature_E.feature"});
bathtub.concat_feature_files(my_queue_of_strings);
bathtub.run_test(phase);
```

## `push_back_feature_file`
```sv
function void push_back_feature_file(string file);
```

Pushes a single string to the end of the internal list of feature files to run.

`file` should be a single filename or a whitespace-separated list of filenames for Gherkin feature files.
e.g.
```sv
bathtub.push_back_feature_file("path/to/features/feature_A.feature");
bathtub.push_back_feature_file("path/to/features/feature_B.feature path/to/features/feature_C.feature");
bathtub.run_test(phase);
```

## `set_report_object`
```sv
function void set_report_object(uvm_report_object report_object);
```

Sets the Bathtub object's report object.

By default, Bathtub is its own UVM report object for the reports (`` `uvm_info()``, `` `uvm_error()``, etc.) it issues.
This accessor assigns a different report object.
e.g.
```sv
bathtub.set_report_object(uvm_root::get()); // Global object
bathtub.set_report_object(bathtub); // Back to self
```

## `get_report_object`
```sv
function uvm_report_object get_report_object();
```

docstring

## `get_sequencer`
```sv
function uvm_sequencer_base get_sequencer();
```

docstring

## `get_sequence_priority`
```sv
function int get_sequence_priority();
```

docstring

## `get_sequence_call_pre_post`
```sv
function bit get_sequence_call_pre_post();
```

docstring

## `get_dry_run`
```sv
function bit get_dry_run();
```

docstring

## `get_starting_scenario_number`
```sv
function int get_starting_scenario_number();
```

docstring

## `get_stopping_scenario_number`
```sv
function int get_stopping_scenario_number();
```

docstring

## `get_include_tags`
```sv
function strings_t get_include_tags();
```

docstring

## `get_exclude_tags`
```sv
function strings_t get_exclude_tags();
```

docstring

## `concat_undefined_steps`
```sv
function void concat_undefined_steps(gherkin_pkg::step steps[$]);
```

docstring


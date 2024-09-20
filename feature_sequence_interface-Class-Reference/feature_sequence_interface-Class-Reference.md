# feature_sequence_interface

[Do not edit anything below this line; it is automatically generated and will get overwritten.]: #
			   		
| Name | Description |
| :--- | :---------- |
| [`` Class feature_sequence_interface ``](#class-feature_sequence_interface) | Interface for feature-level context sequences. |
| [`` get_feature() ``](#get_feature) | Gets a reference to the feature object. |

## `` Class feature_sequence_interface ``
```sv
interface class feature_sequence_interface extends pool_provider_interface;
```

Interface for feature-level context sequences.

The feature-level context sequences implement this interface.
A user step definition sequence can access the current feature-level context sequence through its `get_current_feature_sequence()` function.
   

## `` get_feature() ``
```sv
pure virtual function gherkin_pkg::feature get_feature();
```

Gets a reference to the feature object.

When Bathtub parses a Gherkin feature file, Bathtub creates a `gherkin_pkg::feature` object for it.
The feature-level context sequence contains a reference to the feature object.
A user step definition sequence can retrieve a reference to the feature object with the context sequence's implementation of this function, e.g.:
```sv
gherkin_pkg::feature my_feature = get_current_feature_sequence().get_feature();
```
       


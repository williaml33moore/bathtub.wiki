# "Hello, World!"

The "Hello, World!" example in [`$BATHTUB_VIP_DIR/examples/getting_started/`](https://github.com/williaml33moore/bathtub/blob/pages/examples/getting_started/) is rightfully a tiny example of a Bathtub-empowered testbench.
Still, it's a useful introduction to the anatomy of the creature.

See the [Getting Started](Getting-Started) page for instructions on how to run this example.

# hello_world.feature
The first file is [`$BATHTUB_VIP_DIR/examples/getting_started/hello_world.feature`](https://github.com/williaml33moore/bathtub/blob/pages/examples/getting_started/hello_world.feature):
```gherkin
# hello_world.feature
Feature: Hello, World!
    Scenario: Print a simple message
        Given a Bathtub simulation
        When I print 'Hello, World!'
        Then the test should pass
```
BDD begins with informal discovery of the intended behavior of an upcoming code increment.
The next step is to capture that behavior in a structured, executable format.
Bathtub uses the Gherkin language for formulating behavior.
`hello_world.feature` is a Gherkin file which captures the behavior of our test.
Such files are generally known as feature files, and hence the convention is to use the `.feature` suffix.

Gherkin files are written in plain natural language--English in this case--and hopefully are literally self-explanatory.
Even the most casual reader can discern that the expected behavior of this Bathtub simulation (whatever that means) is to print "Hello, World!".
Bathtub will read this text file and execute it as a test.

Let's break it down, line-by-line.

```gherkin
# hello_world.feature
```
The first line is a comment, and simply gives the name of the file.
A comment line starts with `#` and takes up the whole line.
There are no inline comments.
Comments can go anywhere in the file.
```gherkin
Feature: Hello, World!
```
The second line introduces the feature, and gives it a name, "Hello, World!"
Feature lines begin with the Gherkin keyword, "`Feature:`", with a colon.
A feature file can have only one feature.
```gherkin
    Scenario: Print a simple message
```
The third line introduces the first and only scenario, and gives it a name: "Print a simple message."
Scenario lines begin with the Gherkin keyword, "`Scenario:`, with a colon.
A scenario is a concrete example of the behavior of the feature.
A feature can have any number of scenarios.
Some features are complex and require many examples to illustrate them.

It's conventional to indent Gherkin files to make them easier to read, but it's not required.
Leading and trailing whitespace is ignored.
```gherkin
        Given a Bathtub simulation
```
The fourth, fifth, and sixth lines are the steps that make up the scenario.
Steps are simple sequential statements that break a scenario into discreet chunks.
Gherkin steps [famously](https://www.google.com/search?q=given+when+then) start with the keywords "`Given`", "`When`", or "`Then`", without colons.
There are other keywords as well: "`And`", "`But`", and "`*`", which can be viewed as a bullet point or wildcard.
Choose the keyword that makes your steps and scenarios the most readable.
The convention is to use "`Given`" for setup or preconditions, "`When`" for the triggering action of this scenario, and "`Then`" for the expected outcome.

This "`Given`" step tells us the scenario requires a Bathtub simulation.
```gherkin
        When I print 'Hello, World!'
```
This "`When`" step tells us that we are printing "Hello, World."
```gherkin
        Then the test should pass
```
This "`Then`" step tells us very little, simply that this test should succeed.
In a real scenario, "`Then`" steps would be hard, verifiable checks.
If the "`Then`" fails, the test should fail.
Our "Hello, World!" example is not self-checking.
We'll have to check the log file manually.
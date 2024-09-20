ifndef BATHTUB_VIP_DIR
$(error Environment variable BATHTUB_VIP_DIR is not defined)
endif

SHELL = /bin/sh
.SUFFIXES:
.SUFFIXES: .md .preamble.md .docstring.md .docstring.yaml

# Each page is in its own directory
PAGES=\
	bathtub-Class-Reference/bathtub-Class-Reference.md\
	feature_sequence_interface-Class-Reference/feature_sequence_interface-Class-Reference.md\
	rule_sequence_interface-Class-Reference/rule_sequence_interface-Class-Reference.md\
	scenario_sequence_interface-Class-Reference/scenario_sequence_interface-Class-Reference.md\
	step_attributes_interface-Class-Reference/step_attributes_interface-Class-Reference.md\
	step_static_attributes_interface-Class-Reference/step_static_attributes_interface-Class-Reference.md\
	step_definition_interface-Class-Reference/step_definition_interface-Class-Reference.md\
	test_sequence_interface-Class-Reference/test_sequence_interface-Class-Reference.md\
	Step-Definition-Macros/Step-Definition-Macros.md\
#

YAML_FILES=${PAGES:.md=.docstring.yaml}

vpath %.svh $(BATHTUB_VIP_DIR)/src/bathtub_pkg:$(BATHTUB_VIP_DIR)/src/gherkin_pkg

all : ${PAGES}

%.md: %.preamble.md %.docstring.md | %.touch
	cp $@ $@.bak
	cat $*.preamble.md $*.docstring.md > $*.out.md
	cp $*.out.md $@

%.touch:
	mkdir -p $(@D)
	touch $@

.PRECIOUS: %.touch

%.preamble.md :
	sed -n -e "/^\t\t\t   \t\t$$/q;p" $*.md > $@

%.docstring.md : %.docstring.yaml
	perl scripts/gen_md.pl $< > $@

# This YAML file is not generated from an svh source file.
# Instead it is generated (copied) from a source YAML file.
Step-Definition-Macros/Step-Definition-Macros.docstring.yaml : Step-Definition-Macros/Step-Definition-Macros.src.yaml
	cp $< $@

$(filter-out Step-Definition-Macros/Step-Definition-Macros.docstring.yaml, ${YAML_FILES}) :
	perl scripts/get_doc_strings.pl $< > $@

# Associate svh source files with docstring YAML files.
bathtub-Class-Reference/bathtub-Class-Reference.docstring.yaml : $(BATHTUB_VIP_DIR)/src/bathtub_pkg/bathtub.svh
step_definition_interface-Class-Reference/step_definition_interface-Class-Reference.docstring.yaml : $(BATHTUB_VIP_DIR)/src/bathtub_pkg/step_definition_interface.svh
step_attributes_interface-Class-Reference/step_attributes_interface-Class-Reference.docstring.yaml : $(BATHTUB_VIP_DIR)/src/bathtub_pkg/step_attributes_interface.svh
step_static_attributes_interface-Class-Reference/step_static_attributes_interface-Class-Reference.docstring.yaml : $(BATHTUB_VIP_DIR)/src/bathtub_pkg/step_static_attributes_interface.svh
test_sequence_interface-Class-Reference/test_sequence_interface-Class-Reference.docstring.yaml : $(BATHTUB_VIP_DIR)/src/bathtub_pkg/test_sequence_interface.svh
feature_sequence_interface-Class-Reference/feature_sequence_interface-Class-Reference.docstring.yaml : $(BATHTUB_VIP_DIR)/src/bathtub_pkg/feature_sequence_interface.svh
rule_sequence_interface-Class-Reference/rule_sequence_interface-Class-Reference.docstring.yaml : $(BATHTUB_VIP_DIR)/src/bathtub_pkg/rule_sequence_interface.svh
scenario_sequence_interface-Class-Reference/scenario_sequence_interface-Class-Reference.docstring.yaml : $(BATHTUB_VIP_DIR)/src/bathtub_pkg/scenario_sequence_interface.svh

clean :
	rm -f \
		${PAGES:.md=.docstring.md} \
		${PAGES:.md=.docstring.yaml} \
		${PAGES:.md=.md.bak} \
		${PAGES:.md=.out.md} \
		${PAGES:.md=.preamble.md} \
		${PAGES:.md=.touch} \
		#

FORCE:

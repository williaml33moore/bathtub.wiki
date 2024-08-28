ifndef BATHTUB_VIP_DIR
$(error Environment variable BATHTUB_VIP_DIR is not defined)
endif

SHELL = /bin/sh
.SUFFIXES:
.SUFFIXES: .md .preamble.md .docstring.md .docstring.yaml

# Each page is in its own directory
PAGES=\
	bathtub-Class-Reference/bathtub-Class-Reference.md\
	step_definition_interface-Class-Reference/step_definition_interface-Class-Reference.md\
#

vpath %.svh $(BATHTUB_VIP_DIR)/src/bathtub_pkg:$(BATHTUB_VIP_DIR)/src/gherkin_pkg

all : ${PAGES}

%.md : %.preamble.md %.docstring.md FORCE
	cp $@ $@.bak
	cat $*.preamble.md $*.docstring.md > $*.out.md
	cp $*.out.md $@

%.preamble.md :
	sed -n -e "/^\t\t\t   \t\t$$/q;p" $*.md > $@

%.docstring.md : %.docstring.yaml
	perl scripts/gen_md.pl $< > $@

# bathtub-Class-Reference/bathtub-Class-Reference.md : bathtub-Class-Reference/preamble.md bathtub-Class-Reference/docstring.md
# 	cp bathtub-Class-Reference/bathtub-Class-Reference.md bathtub-Class-Reference/bathtub-Class-Reference.md.bak
# 	cat bathtub-Class-Reference/preamble.md bathtub-Class-Reference/docstring.md > bathtub-Class-Reference/bathtub-Class-Reference.out.md
# 	cp bathtub-Class-Reference/bathtub-Class-Reference.out.md bathtub-Class-Reference/bathtub-Class-Reference.md

# bathtub-Class-Reference/preamble.md :
# 	sed -n -e "/^\t\t\t   \t\t$$/q;p" bathtub-Class-Reference/bathtub-Class-Reference.md > bathtub-Class-Reference/preamble.md

bathtub-Class-Reference/bathtub-Class-Reference.docstring.yaml : $(BATHTUB_VIP_DIR)/src/bathtub_pkg/bathtub.svh
	perl scripts/get_doc_strings.pl $< > $@
	
step_definition_interface-Class-Reference/step_definition_interface-Class-Reference.docstring.yaml : $(BATHTUB_VIP_DIR)/src/bathtub_pkg/step_definition_interface.svh
	perl scripts/get_doc_strings.pl $< > $@

# bathtub-Class-Reference/docstring.md : bathtub-Class-Reference/docstring.yaml
# 	perl scripts/gen_md.pl bathtub-Class-Reference/docstring.yaml > bathtub-Class-Reference/docstring.md

clean :
	rm -f \
		${PAGES:.md=.preamble.md} \
		${PAGES:.md=.docstring.md} \
		${PAGES:.md=.docstring.yaml} \
		${PAGES:.md=.out.md} \
		${PAGES:.md=.md.bak} \
		#
FORCE:

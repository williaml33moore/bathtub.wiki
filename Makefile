ifndef BATHTUB_VIP_DIR
$(error Environment variable BATHTUB_VIP_DIR is not defined)
endif

all: bathtub-Class-Reference/bathtub-Class-Reference.md

bathtub-Class-Reference/bathtub-Class-Reference.md: bathtub-Class-Reference/preamble.md bathtub-Class-Reference/docstring.md
	cp bathtub-Class-Reference/bathtub-Class-Reference.md bathtub-Class-Reference/bathtub-Class-Reference.md.bak
	cat bathtub-Class-Reference/preamble.md bathtub-Class-Reference/docstring.md > bathtub-Class-Reference/bathtub-Class-Reference.out.md
	cp bathtub-Class-Reference/bathtub-Class-Reference.out.md bathtub-Class-Reference/bathtub-Class-Reference.md

bathtub-Class-Reference/preamble.md:
	sed -n -e "/^\t\t\t   \t\t$$/q;p" bathtub-Class-Reference/bathtub-Class-Reference.md > bathtub-Class-Reference/preamble.md

bathtub-Class-Reference/docstring.yaml: $(BATHTUB_VIP_DIR)/src/bathtub_pkg/bathtub.svh
	perl bathtub-Class-Reference/get_doc_strings.pl $(BATHTUB_VIP_DIR)/src/bathtub_pkg/bathtub.svh > bathtub-Class-Reference/docstring.yaml

bathtub-Class-Reference/docstring.md: bathtub-Class-Reference/docstring.yaml
	perl bathtub-Class-Reference/gen_md.pl bathtub-Class-Reference/docstring.yaml > bathtub-Class-Reference/docstring.md

clean:
	rm -f \
		bathtub-Class-Reference/preamble.md \
		bathtub-Class-Reference/docstring.yaml \
		bathtub-Class-Reference/docstring.md \
		bathtub-Class-Reference/bathtub-Class-Reference.md.bak \
		bathtub-Class-Reference/bathtub-Class-Reference.out.md \
		#
FORCE:

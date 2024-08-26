ifndef BATHTUB_VIP_DIR
$(error Environment variable BATHTUB_VIP_DIR is not defined)
endif

all: bathtub-Class-Reference/bathtub-Class-Reference.md

bathtub-Class-Reference/bathtub-Class-Reference.md: bathtub-Class-Reference/bathtub-Class-Reference.preamble.md bathtub-Class-Reference/bathtub.docstring.md FORCE
	cp bathtub-Class-Reference/bathtub-Class-Reference.md bathtub-Class-Reference/bathtub-Class-Reference.md.bak
	cat bathtub-Class-Reference/bathtub-Class-Reference.preamble.md bathtub-Class-Reference/bathtub.docstring.md > bathtub-Class-Reference/bathtub-Class-Reference.out.md
	cp bathtub-Class-Reference/bathtub-Class-Reference.out.md bathtub-Class-Reference/bathtub-Class-Reference.md

bathtub-Class-Reference/bathtub-Class-Reference.preamble.md: bathtub-Class-Reference/bathtub-Class-Reference.md
	sed -n -e "/			   		/q;p" bathtub-Class-Reference/bathtub-Class-Reference.md > bathtub-Class-Reference/bathtub-Class-Reference.preamble.md

bathtub-Class-Reference/bathtub.docstring.md: $(BATHTUB_VIP_DIR)/src/bathtub_pkg/bathtub.svh
	perl bathtub-Class-Reference/get_doc_strings.pl $(BATHTUB_VIP_DIR)/src/bathtub_pkg/bathtub.svh > bathtub-Class-Reference/bathtub.docstring.md

clean:
	rm -f bathtub-Class-Reference/bathtub-Class-Reference.md.bak bathtub-Class-Reference/bathtub.docstring.md bathtub-Class-Reference/bathtub-Class-Reference.out.md bathtub-Class-Reference/bathtub-Class-Reference.preamble.md 

FORCE:

all: bathtub-Class-Reference/bathtub-Class-Reference.md

bathtub-Class-Reference/bathtub-Class-Reference.md: FORCE
	cp bathtub-Class-Reference/bathtub-Class-Reference.md bathtub-Class-Reference/bathtub-Class-Reference.md.bak
	perl bathtub-Class-Reference/get_doc_strings.pl ${BATHTUB_VIP_DIR}/src/bathtub_pkg/bathtub.svh > bathtub-Class-Reference/bathtub.docstring.md
	sed -e "/			   		/{d;q}" bathtub-Class-Reference/bathtub-Class-Reference.md > bathtub-Class-Reference/bathtub-Class-Reference.preamble.md
	cat bathtub-Class-Reference/bathtub-Class-Reference.preamble.md bathtub-Class-Reference/bathtub.docstring.md > bathtub-Class-Reference/bathtub-Class-Reference.out.md
	cp bathtub-Class-Reference/bathtub-Class-Reference.out.md bathtub-Class-Reference/bathtub-Class-Reference.md

FORCE:

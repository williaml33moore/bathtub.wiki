#!/usr/bin/perl -w

use YAML::PP;

$doc_marker_begin = '\(\*\s*doc\$?([a-zA-Z0-9_$])*\s*=';
$doc_marker_end = '\*\)';
$element_end_marker = ';';

@records = ();

$doc_marker = '';
$doc_string = [];
$element = [];

$state = 'START';
while (<>) {
    chomp;
    if ($state eq 'START') {
        if (/$doc_marker_begin/) {
            s/\\$//;
            $doc_marker = $doc_marker_begin;
            $doc_string = [];
            $state = 'DOC_STRING';
            undef $leading_whitespace;
            next;
        }
    }
    if ($state eq 'DOC_STRING') {
        # Observe leading whitespace in the first line
        if (!defined $leading_whitespace) {
            /^(\s*)/;
            $leading_whitespace = $1;
        }
        s/\\$//; # Strip trailing backslash
        s/\\[^nt\"vfadx]//g; # Strip backslashes from un-special sequences
        s/[^\\]"//; # Strip closing double quote iff it is unescaped.
        s/\\"/"/g; # Unescape double quotes
        s/^$leading_whitespace//; # Trim leading whitespace
        s/\\n$//; # Strip trailing newline
        if (/$doc_marker_end/) {
            $state = 'ELEMENT';
            $element = [];
            $leading_whitespace = "";
            next;
        }
        push @$doc_string, $_;
    }
    if ($state eq 'ELEMENT') {
        if (scalar(@$element) == 0) {
            # Observe leading whitespace in the first line
            /^(\s*)/;
            $leading_whitespace = $1;
        }
        s/^$leading_whitespace//; # Trim leading whitespace from all lines
        push @$element, $_;
        if (/$element_end_marker/) {
            $state = 'START';
            # Derive element's type and attributes from the first line.
            if ($element->[0] =~ /\b(task|function)\b/) {
                $element_type = 'class_method';
                $element->[0] =~ /([a-zA-Z_][a-zA-Z0-9_\$]*)\s*\([^(]*$/;
                $element_identifier = $1;
            } elsif ($element->[0] =~ /\b(class)\b/) {
                $element_type = 'class_declaration';
                $element->[0] =~ /\bclass\b\s+([a-zA-Z_][a-zA-Z0-9_\$]*)/;
                $element_identifier = $1;
            }
            $record = {
                'type' => $element_type,
                'identifier' => $element_identifier,
                'element' => $element,
                'doc_string' => $doc_string,
            };
            push @records, $record;
            next;
        }
    }
}

$ypp = YAML::PP->new;
$yaml = $ypp->dump_string(\@records);
print $yaml;

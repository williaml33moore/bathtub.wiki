#!/usr/bin/perl -w

use YAML::PP;

$doc_marker_begin = '\(\*\s*doc\$?([a-zA-Z0-9_$])*\s*=';
$doc_marker_end = '\*\)';
$tf_end_marker = ';';

@records = ();

$doc_marker = '';
$doc_string = [];
$tf_header = [];

$state = 'START';
while (<>) {
    chomp;
    if ($state eq 'START') {
        if (/$doc_marker_begin/) {
            s/\\$//;
            $doc_marker = $doc_marker_begin;
            $doc_string = [];
            $state = 'DOC_STRING';
            next;
        }
    }
    if ($state eq 'DOC_STRING') {
        s/\\$//; # Strip trailing backslashes
        s/\\"/"/g; # Unescape double quotes
        if (/$doc_marker_end/) {
            $state = 'CLASS_METHOD';
            $tf_header = [];
            undef $leading_whitespace;
            next;
        }
        push @$doc_string, $_;
    }
    if ($state eq 'CLASS_METHOD') {
        if (!defined $leading_whitespace) {
            # Observe leading whitespace in the first line
            /^(\s*)/;
            $leading_whitespace = $1;
        }
        if (defined $leading_whitespace) {
            s/^$leading_whitespace//; # Trim leading whitespace from all lines
        }
        push @$tf_header, $_;
        if (/$tf_end_marker/) {
            $state = 'START';
            $tf_header->[0] =~ /([a-zA-Z_][a-zA-Z0-9_\$]*)\s*\([^(]*$/;
            $tf_identifier = $1;
            $record = {
                'tf_identifier' => $tf_identifier,
                'tf_header' => $tf_header,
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

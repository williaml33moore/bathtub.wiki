#!/usr/bin/perl -w

$doc_marker_begin = '\(\*\s*doc\$?([a-zA-Z0-9_$])*\s*=';
$doc_marker_end = '\*\)';
$tf_end_marker = ';';
$file_separator = "\t\t\t   \t\t"; # 0x1C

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
            $state = 'TASK_FUNCTION';
            $tf_header = [];
            next;
        }
        push @$doc_string, $_;
    }
    if ($state eq 'TASK_FUNCTION') {
        s/^\s*//; # Trim leading whitespace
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

print("\n", $file_separator, "\n");

print("| Name | Description |\n");
print("| :--- | :---------- |\n");
foreach $record (@records) {
    printf("| [`%s`](#%s) | %s |\n", $record->{'tf_identifier'}, $record->{'tf_identifier'}, $record->{'doc_string'}[0]);
}
print ("\n");


foreach $record (@records) {
    print ("## `" , $record->{'tf_identifier'}, "`\n");
    print ('```sv', "\n");
    print join("\n", @{$record->{'tf_header'}});
    print "\n";
    print ('```', "\n");
    print "\n";
    print join("\n", @{$record->{'doc_string'}});
    print "\n\n";
}

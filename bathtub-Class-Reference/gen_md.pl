#!/usr/bin/perl -w

use YAML::PP;

$file_separator = "\t\t\t   \t\t"; # 0x1C

$records = [];
$yaml = "";

while (<>) {
    $yaml .= $_;
}

$ypp = YAML::PP->new;
$records = $ypp->load_string($yaml);

print($file_separator, "\n");

print("| Name | Description |\n");
print("| :--- | :---------- |\n");
foreach $record (@$records) {
    printf("| [`%s()`](#%s) | %s |\n", $record->{'tf_identifier'}, $record->{'tf_identifier'}, $record->{'doc_string'}[0]);
}
print ("\n");


foreach $record (@$records) {
    print ("## `" , $record->{'tf_identifier'}, "()`\n");
    print ('```sv', "\n");
    print join("\n", @{$record->{'tf_header'}});
    print "\n";
    print ('```', "\n");
    print "\n";
    print join("\n", @{$record->{'doc_string'}});
    print "\n\n";
}

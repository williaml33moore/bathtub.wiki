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
    if ($record->{'type'} eq 'class_method') {
        $suffix = '()';
    } else {
        $suffix = '';
    }
    printf("| [`%s%s`](#%s) | %s |\n", $record->{'identifier'}, $suffix, $record->{'identifier'}, $record->{'doc_string'}[0]);
}
print ("\n");


foreach $record (@$records) {
    print ("## `" , $record->{'identifier'}, "()`\n");
    print ('```sv', "\n");
    print join("\n", @{$record->{'element'}});
    print "\n";
    print ('```', "\n");
    print "\n";
    print join("\n", @{$record->{'doc_string'}});
    print "\n\n";
}

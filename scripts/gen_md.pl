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
    $label = &record_label($record);
    $anchor = &anchor_from_label($label);
    printf("| [`` %s ``](#%s) | %s |\n", $label, $anchor, $record->{'doc_string'}[0]);
}
print ("\n");

foreach $record (@$records) {
    $label = &record_label($record);
    $anchor = &anchor_from_label($label);
    print ("## `` " , $label, " ``\n");
    print ('```sv', "\n");
    print join("\n", @{$record->{'element'}});
    print "\n";
    print ('```', "\n");
    print "\n";
    print join("\n", @{$record->{'doc_string'}});
    print "\n\n";
}

sub record_label {
    my $record = shift;
    if ($record->{'type'} eq 'class_method') {
        return $record->{'identifier'} . '()';
    } elsif ($record->{'type'} eq 'class_declaration') {
        return 'Class ' . $record->{'identifier'};
    } elsif ($record->{'type'} eq 'text_macro_definition') {
        return '`define ' . $record->{'identifier'};
    } else {
        die("Unknown type: " . $record->{'type'});
    }
}

sub anchor_from_label {
    my $label = shift;
    my $anchor = $label;
    $anchor =~ s/ /-/g;
    $anchor =~ s/[()`]//g;
    $anchor = lc $anchor;
    return $anchor;
}

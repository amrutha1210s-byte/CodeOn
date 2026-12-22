use strict;
use warnings;
use lib 'lib';
use CodeOn::Sequence;
my $sequence =  "ATGGCTTTTAA";
my $validation = CodeOn::Sequence::validate_sequence($sequence);
my $result = CodeOn::Sequence::identify_codons(
    $validation->{sequence},
    $validation->{analysis_eligible}
);
if ($result->{valid})
{
    print "Identified Codons:\n";
    foreach my $codon (@{$result->{codons}})
    {
        print "$codon\n";
    }
    print "\nIncomplete Codon: ";
    if ($result->{incomplete} ne "")
    {
        print "$result->{incomplete}\n";
    }
    else
    {
        print "None\n";
    }
}
else
{
    print $result->{message};
}
my $count_result = CodeOn::Sequence::count_codons(
    $result->{codons},
    $validation->{analysis_eligible}
);
if ($count_result->{valid})
{
    print "\nCodon Counts:\n";
    foreach my $codon (sort keys %{$count_result->{codon_count}})
    {
        print "$codon : $count_result->{codon_count}{$codon}\n";
    }
}
my $translation_result = CodeOn::Sequence::translate_sequence(
    $result->{codons},
    $validation->{analysis_eligible}
);
if ($translation_result->{valid})
{
    print "\nProtein Sequence:\n";
    print join(" - ", @{$translation_result->{protein}}), "\n";
}
use strict;
use warnings;
use lib 'lib';
use CodeOn::Sequence;
my @sequences =
(
    "ATGC",
    "AAGC",
    "AUGC",
    "GGCC",
    "ATGCRN",
    "AAGGC"
);
foreach my $sequence (@sequences)
{
    print "Original Sequence: $sequence\n";
    my $validation = CodeOn::Sequence::validate_sequence($sequence);
    if (!$validation->{analysis_eligible})
    {
        print "Sequence is not eligible for manipulation.\n";
        print "Message: $validation->{message}\n";
        print "-----------------------------\n";
        next;
    }
    my $original = $validation->{sequence};
    my $eligible = $validation->{analysis_eligible};
    my $reverse = CodeOn::Sequence::reverse_sequence
    (
        $original, $eligible
    );
    my $complement = CodeOn::Sequence::complement_sequence(
        $original, $eligible
    );
    my $reverse_complement = CodeOn::Sequence::reverse_complement(
        $original, $eligible
    );
    print "Sequence Type: $validation->{type}\n";
    print "Length: $validation->{length}\n";
    print "Complement: $complement->{complement}\n";
    print "Reversed: $reverse->{reversed}\n";
    print "Reverse Complement: $reverse_complement->{reverse_complement}\n";
}
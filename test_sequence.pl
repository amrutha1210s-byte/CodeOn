use strict;
use warnings;
use lib 'lib';
use CodeOn::Sequence;
my @sequences =
(
    "ATGCRN",
    "AUGCRN",
    "AAGGC",
    "ATGC",
    "AUGC",
    "ATGUC",
    "ATGXG",
    "NNN",
    "atgc",
    "augc",
    "AT G C",
    "ARY",
    "SWK",
    "MBDHVN",
    "RYSWKMBDHVN",
    "ATGCRYSW",
    "AUGCMBDHVN",
    "NNNATGC",
    "NNNAUGC",
    "",
    "ATGCGATCGATCGATCGATCG",
    "AUGCGAUCGAUCGAUCGAUC",
    "AAAAAA",
    "GGGGGG",
    "CCCCCC",
    "TTTTTT",
    "UUUUUU"
);
foreach my $seq (@sequences)
{
    my $result = CodeOn::Sequence::validate_sequence($seq);
    print "Sequence: $seq\n";
    print "Valid: $result->{valid}\n";
    print "Message: $result->{message}\n";
    if ($result->{valid})
    {
        print "Type: $result->{type}\n";
        print "Length: $result->{length}\n";
        print "Analysis Eligible: $result->{analysis_eligible}\n";
        if ($result->{analysis_eligible})
        {
            print "Ambiguous Count: $result->{ambiguous_count}\n";
            if ($result->{type} eq "DNA")
            {
                print "A Count: $result->{a_count}\n";
                print "G Count: $result->{g_count}\n";
                print "C Count: $result->{c_count}\n";
                print "T Count: $result->{t_count}\n";
                print "A Percentage: $result->{a_percentage}%\n";
                print "G Percentage: $result->{g_percentage}%\n";
                print "C Percentage: $result->{c_percentage}%\n";
                print "T Percentage: $result->{t_percentage}%\n";
                print "AT Count: $result->{at_count}\n";
                print "AT Percentage: $result->{at_percentage}%\n";
            }
            elsif ($result->{type} eq "RNA")
            {
                print "A Count: $result->{a_count}\n";
                print "G Count: $result->{g_count}\n";
                print "C Count: $result->{c_count}\n";
                print "U Count: $result->{u_count}\n";
                print "A Percentage: $result->{a_percentage}%\n";
                print "G Percentage: $result->{g_percentage}%\n";
                print "C Percentage: $result->{c_percentage}%\n";
                print "U Percentage: $result->{u_percentage}%\n";
                print "AU Count: $result->{au_count}\n";
                print "AU Percentage: $result->{au_percentage}%\n";
            }
            print "GC Count: $result->{gc_count}\n";
            print "GC Percentage: $result->{gc_percentage}%\n";
        }
    }
}
use strict;
use warnings;
use lib 'lib';
use CodeOn::Sequence;
my $sequence = "ATGAAACCC";
my $validation = CodeOn::Sequence::validate_sequence($sequence);
if ($validation->{analysis_eligible})
{
    my $result = CodeOn::Sequence::find_six_frame_orfs(
        $validation->{sequence},
        $validation->{analysis_eligible},
        $validation->{type}
    );
    if ($result->{valid})
    {
        # Part 1: Display all six reading frames
        print "\nSIX READING FRAMES \n";
        foreach my $frame (sort keys %{$result->{frames}})
        {
            print "\nReading Frame $frame:\n";
            print "Codons: ";
            if (scalar(@{$result->{frames}{$frame}}) > 0)
            {
                print join(" | ", @{$result->{frames}{$frame}});
            }
            else
            {
                print "No complete codons";
            }
            print "\n";
            # Display leftover nucleotides separately
            print "Leftover Nucleotides: ";
            if ($result->{leftovers}{$frame} ne "")
            {
                print $result->{leftovers}{$frame};
            }
            else
            {
                print "None";
            }
            print "\n";
        }
        # Part 2: Display strict ORF detection results
        print "\nORF DETECTION RESULTS\n";
        foreach my $frame (sort keys %{$result->{orf_results}})
        {
            print "\nReading Frame $frame:\n";
            my $orfs = $result->{orf_results}{$frame};
            if (scalar(@{$orfs}) == 0)
            {

                print $result->{orf_messages}{$frame}, "\n";

            }
            else
            {
                foreach my $orf (@{$orfs})
                {
                    print "Status: $orf->{status}\n";
                    print "Codons: ",
                          join(" | ", @{$orf->{codons}}), "\n";
                    print "Protein: ",
                          join(" - ", @{$orf->{protein}}), "\n";
                }
            }
        }
    }
    else
    {
        print $result->{message};
    }
}
else
{
    print $validation->{message};
}
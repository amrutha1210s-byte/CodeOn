package CodeOn::Sequence;
use strict;
use warnings;
sub validate_sequence
{
    my ($sequence) = @_;
    return
    {
        valid   => 0,
        message => "Sequence is empty"
    } unless defined $sequence && length $sequence;
    # Normalize sequence
    $sequence = uc($sequence);
    $sequence =~ s/\s+//g;
    return
    {
        valid   => 0,
        message => "Sequence is empty"
    } unless length $sequence;
    # Validate nucleotide characters
    if ($sequence =~ /[^ATGCURYSWKMBDHVN]/)
    {
        return
        {
            valid   => 0,
            message => "Invalid characters found"
        };
    }
    if ($sequence =~ /T/ && $sequence =~ /U/)
    {
        return
        {
            valid   => 0,
            message => "Sequence contains both T and U"
        };
    }
    # Identify sequence type
    my $type = "Undetermined";
    $type = "DNA" if $sequence =~ /T/;
    $type = "RNA" if $sequence =~ /U/;
    # Check sequence is eligible for detailed analysis
    my $analysis_eligible = 0;
    if(($type eq "DNA" && $sequence !~ /[^ATGC]/)||($type eq "RNA" && $sequence !~ /[^AUGC]/))
    {
        $analysis_eligible = 1;
    }
    if (!$analysis_eligible)
    {
        my $message = "Sequence type could not be determined";
        if ($sequence =~ /[RYSWKMBDHVN]/)
        {
            $message = "Sequence contains ambiguous nucleotides";
        }
    return
    {
        valid            => 1,
        type             => $type,
        length           => length($sequence),
        analysis_eligible => 0,
        message          => $message
    };
}
    # Common calculations
    my $length = length($sequence);
    my $ambiguous_count = () = $sequence =~ /[RYSWKMBDHVN]/g;
    my $a_count = () = $sequence =~ /A/g;
    my $t_count = () = $sequence =~ /T/g;
    my $g_count = () = $sequence =~ /G/g;
    my $c_count = () = $sequence =~ /C/g;
    my $u_count = () = $sequence =~ /U/g;
    my $gc_count = $g_count + $c_count;
    my $a_percentage;
    my $g_percentage;
    my $c_percentage;
    my $valid_base_count = $a_count + $t_count + $g_count + $c_count + $u_count;
    if ($valid_base_count > 0)
    {
    $a_percentage = ($a_count / $valid_base_count) * 100;
    $g_percentage = ($g_count / $valid_base_count) * 100;
    $c_percentage = ($c_count / $valid_base_count) * 100;
    }
    # Common GC percentage
    my $gc_percentage;
    if ($valid_base_count > 0)
    {
        $gc_percentage = ($gc_count / $valid_base_count) * 100;
    }
    # Common result
    my %result =
    (
        valid            => 1,
        analysis_eligible => 1,
        type             => $type,
        sequence         => $sequence,
        length           => $length,
        ambiguous_count  => $ambiguous_count,
        gc_count         => $gc_count,
        gc_percentage    => $gc_percentage,
        message          => "Valid $type sequence",
    );
    if ($type eq "DNA")
    {
        my $at_count = $a_count + $t_count;
        my $at_percentage;
    if ($valid_base_count > 0)
    {
        $at_percentage = ($at_count / $valid_base_count) * 100;
    }
        $result{a_count}       = $a_count;
        $result{g_count}       = $g_count;
        $result{c_count}       = $c_count;
        $result{t_count}       = $t_count;
        $result{a_percentage}  = $a_percentage;
        $result{g_percentage}  = $g_percentage;
        $result{c_percentage}  = $c_percentage;
        my $t_percentage;
    if ($valid_base_count > 0)
    {
        $t_percentage = ($t_count / $valid_base_count) * 100;
    }
        $result{t_percentage} = $t_percentage;
        $result{at_count}      = $at_count;
        $result{at_percentage} = $at_percentage;
    }
    elsif ($type eq "RNA")
    {
        my $au_count = $a_count + $u_count;
        my $au_percentage;
    if ($valid_base_count > 0)
    {
        $au_percentage = ($au_count / $valid_base_count) * 100;
    }
    $result{a_count} = $a_count;
    $result{g_count} = $g_count;
    $result{c_count} = $c_count;
    $result{u_count} = $u_count;
    $result{a_percentage} = $a_percentage;
    $result{g_percentage} = $g_percentage;
    $result{c_percentage} = $c_percentage;
    my $u_percentage;
    if ($valid_base_count > 0)
    {
        $u_percentage = ($u_count / $valid_base_count) * 100;
    }
    $result{u_percentage} = $u_percentage;
    $result{au_count}     = $au_count;
    $result{au_percentage} = $au_percentage;
    }
    return \%result;
}
sub reverse_sequence
{
    my ($sequence, $analysis_eligible) = @_;
    return
    {
        valid   => 0,
        message => "Sequence is not eligible for manipulation"
    } unless $analysis_eligible;
    # Reverse the sequence
    my $reversed = reverse($sequence);
    return
    {
    valid    => 1,
    reversed => $reversed,
    message  => "Sequence reversed successfully"
    };
}
sub complement_sequence
{
    my ($sequence, $analysis_eligible) = @_;
    return
    {
        valid   => 0,
        message => "Sequence is not eligible for manipulation"
    } unless $analysis_eligible;
    my %complement;
    if ($sequence =~ /T/)
    {
        %complement =
        (
            A => 'T',
            T => 'A',
            G => 'C',
            C => 'G'
        );
    }
    else
    {
        %complement =
        (
            A => 'U',
            U => 'A',
            G => 'C',
            C => 'G'
        );
    }
    my $complemented = "";
    foreach my $base (split //, $sequence)
    {
        $complemented .= $complement{$base};
    }
    return
    {
        valid      => 1,
        complement => $complemented,
        message    => "Complement generated successfully"
    };
}
sub reverse_complement
{
    my ($sequence, $analysis_eligible) = @_;
    return
    {
        valid   => 0,
        message => "Sequence is not eligible for manipulation"
    } unless $analysis_eligible;
    # Generate complement
    my $result = complement_sequence($sequence, $analysis_eligible);
    return $result unless $result->{valid};
    # Reverse the complementary sequence
    my $reverse_complement = reverse($result->{complement});
    return
    {
        valid            => 1,
        reverse_complement => $reverse_complement,
        message          => "Reverse complement generated successfully"
    };
}
sub identify_codons
{
    my ($sequence, $analysis_eligible) = @_;
    return
    {
        valid   => 0,
        message => "Sequence is not eligible for codon analysis"
    } unless $analysis_eligible;
    my @codons;
    # Divide sequence into groups of three
    for (my $i = 0; $i + 2 < length($sequence); $i += 3)
    {
        my $codon = substr($sequence, $i, 3);
        push @codons, $codon;
    }
    # Identify leftover nucleotides
    my $incomplete = "";
    my $remaining = length($sequence) % 3;
    if ($remaining > 0)
    {
        $incomplete = substr($sequence, length($sequence) - $remaining);
    }
    return
    {
        valid      => 1,
        codons     => \@codons,
        incomplete => $incomplete,
        message    => "Codons identified successfully"
    };
}
sub count_codons
{
    my ($codons, $analysis_eligible) = @_;
    return
    {
        valid   => 0,
        message => "Sequence is not eligible for codon analysis"
    } unless $analysis_eligible;
    # Count each codon
    my %codon_count;
    foreach my $codon (@{$codons})
    {
        $codon_count{$codon}++;
    }
    return
    {
        valid       => 1,
        codon_count => \%codon_count,
        message     => "Codons counted successfully"
    };
}
sub translate_sequence
{
    my ($codons, $analysis_eligible) = @_;
    return
    {
        valid   => 0,
        message => "Sequence is not eligible for protein translation"
    } unless $analysis_eligible;
    my %genetic_code =
    (
        TTT => "Phe", TTC => "Phe",
        TTA => "Leu", TTG => "Leu",
        TCT => "Ser", TCC => "Ser",
        TCA => "Ser", TCG => "Ser",
        TAT => "Tyr", TAC => "Tyr",
        TAA => "*",   TAG => "*",
        TGT => "Cys", TGC => "Cys",
        TGA => "*",   TGG => "Trp",

        CTT => "Leu", CTC => "Leu",
        CTA => "Leu", CTG => "Leu",
        CCT => "Pro", CCC => "Pro",
        CCA => "Pro", CCG => "Pro",
        CAT => "His", CAC => "His",
        CAA => "Gln", CAG => "Gln",
        CGT => "Arg", CGC => "Arg",
        CGA => "Arg", CGG => "Arg",

        ATT => "Ile", ATC => "Ile",
        ATA => "Ile", ATG => "Met",
        ACT => "Thr", ACC => "Thr",
        ACA => "Thr", ACG => "Thr",
        AAT => "Asn", AAC => "Asn",
        AAA => "Lys", AAG => "Lys",
        AGT => "Ser", AGC => "Ser",
        AGA => "Arg", AGG => "Arg",

        GTT => "Val", GTC => "Val",
        GTA => "Val", GTG => "Val",
        GCT => "Ala", GCC => "Ala",
        GCA => "Ala", GCG => "Ala",
        GAT => "Asp", GAC => "Asp",
        GAA => "Glu", GAG => "Glu",
        GGT => "Gly", GGC => "Gly",
        GGA => "Gly", GGG => "Gly"
    );
    # Translate each codon
    my @protein;
    foreach my $codon (@{$codons})
    {
        my $lookup_codon = $codon;
        $lookup_codon =~ tr/U/T/;
        push @protein, $genetic_code{$lookup_codon};
    }
    return
    {
        valid   => 1,
        protein => \@protein,
        message => "Protein translation completed successfully"
    };
}
sub identify_reading_frames
{
    my ($sequence, $analysis_eligible) = @_;
    return
    {
        valid   => 0,
        message => "Sequence is not eligible for ORF analysis"
    } unless $analysis_eligible;
    # Generate reverse complement
    my $reverse_result = reverse_complement($sequence, $analysis_eligible);
    return $reverse_result unless $reverse_result->{valid};
    my $reverse_sequence = $reverse_result->{reverse_complement};
    # Store all six reading frames and their leftovers
    my %frames;
    my %leftovers;
    my @strands =
    (
        ["+", $sequence],
        ["-", $reverse_sequence]
    );
    foreach my $strand (@strands)
    {
        my ($direction, $current_sequence) = @{$strand};
        for (my $start = 0; $start < 3; $start++)
        {
            my @codons;
            # Extract complete codons
            for (my $i = $start; $i + 2 < length($current_sequence); $i += 3)
            {
                my $codon = substr($current_sequence, $i, 3);
                push @codons, $codon;
            }
            # Extract leftover nucleotides
            my $remaining = (length($current_sequence) - $start) % 3;
            my $leftover = "";
            if ($remaining > 0)
            {
                my $leftover_start = length($current_sequence) - $remaining;
                $leftover = substr($current_sequence, $leftover_start);
            }
            # Name the reading frame
            my $frame_name = $direction . ($start + 1);
            # Store codons and leftovers separately
            $frames{$frame_name} = \@codons;
            $leftovers{$frame_name} = $leftover;
        }
    }
    return
    {
        valid     => 1,
        frames    => \%frames,
        leftovers => \%leftovers,
        message   => "Six reading frames identified successfully"
    };
}

sub detect_orfs_in_frame
{
    my ($codons, $frame, $sequence_type) = @_;
    my @start_positions;
    my @orfs;
    my $start_codon;
    my @stop_codons;
    if ($sequence_type eq "DNA")
    {
        $start_codon = "ATG";
        @stop_codons = ("TAA", "TAG", "TGA");
    }
    else
    {
        $start_codon = "AUG";
        @stop_codons = ("UAA", "UAG", "UGA");
    }
    # Scan through all codons
    for (my $i = 0; $i < scalar(@{$codons}); $i++)
    {
        my $current_codon = $codons->[$i];
        # Identify start codons
        if ($current_codon eq $start_codon)
        {
            push @start_positions, $i;
        }
        # Identify stop codons
        if (grep { $_ eq $current_codon } @stop_codons)
        {
            # Create ORFs for all previous start codons
            foreach my $start (@start_positions)
            {
                my @orf_codons = @{$codons}[$start .. $i];
                push @orfs,
                {
                    frame  => $frame,
                    start  => $start,
                    stop   => $i,
                    codons => \@orf_codons,
                    status => "Complete"
                };
            }
            # Clear processed start positions
            @start_positions = ();
        }
    }
    my $message;
    if (scalar(@orfs) > 0)
    {
        $message = "Complete ORF(s) identified successfully";
    }
    else
    {
        my $has_start = 0;
        my $has_stop = 0;
        foreach my $codon (@{$codons})
        {
            if ($codon eq $start_codon)
            {
                $has_start = 1;
            }
            if (grep { $_ eq $codon } @stop_codons)
            {
                $has_stop = 1;
            }
        }
        if ($has_start && $has_stop)
        {
            $message = "Start and stop codons found, but no complete ORF in the correct order";
        }
        elsif ($has_start)
        {
            $message = "Start codon found, but no in-frame stop codon";
        }
        elsif ($has_stop)
        {
            $message = "Stop codon found, but no preceding start codon";
        }
        else
        {
            $message = "No start or stop codon found in this reading frame";
        }
    }
    return
    {
        valid   => 1,
        orfs    => \@orfs,
        message => $message
    };
}

sub find_six_frame_orfs
{
    my ($sequence, $analysis_eligible, $sequence_type) = @_;
    return
    {
        valid   => 0,
        message => "Sequence is not eligible for ORF analysis"
    } unless $analysis_eligible;
    # Identify all six reading frames
    my $frame_result = identify_reading_frames(
        $sequence,
        $analysis_eligible
    );
    return $frame_result unless $frame_result->{valid};
    my $frames = $frame_result->{frames};
    my $leftovers = $frame_result->{leftovers};
    # Store ORF results for all six frames
    my %orf_results;
    my %orf_messages;
    foreach my $frame (sort keys %{$frames})
    {
        my $result = detect_orfs_in_frame(
            $frames->{$frame},
            $frame,
            $sequence_type
        );
        return $result unless $result->{valid};
        $orf_results{$frame} = $result->{orfs};
        $orf_messages{$frame} = $result->{message};
        # Translate only complete ORFs
        foreach my $orf (@{$orf_results{$frame}})
        {
            if ($orf->{status} eq "Complete")
            {
                my $translation = translate_sequence(
                    $orf->{codons},
                    $analysis_eligible
                );
                if ($translation->{valid})
                {
                    $orf->{protein} = $translation->{protein};
                }
            }
        }
    }
    return
    {
        valid        => 1,
        frames       => $frames,
        leftovers    => $leftovers,
        orf_results  => \%orf_results,
        orf_messages => \%orf_messages,
        message      => "Six-frame ORF analysis completed successfully"
    };
}
1;
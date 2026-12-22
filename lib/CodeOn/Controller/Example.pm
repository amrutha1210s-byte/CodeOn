package CodeOn::Controller::Example;
use Mojo::Base 'Mojolicious::Controller', -signatures;
use CodeOn::Sequence;
# This action will render a template
sub welcome ($self)
{
  # Render template "example/welcome.html.ep" with message
  $self->render;
}
sub analysis ($self)
{
    $self->render
    (
        template => 'analysis/index',
        sequence => ''
    );
}
sub analyze ($self)
{
    # Receive sequence from website
    my $sequence = $self->param('sequence');
    # Module 1: Basic Sequence Analysis
    my $validation = CodeOn::Sequence::validate_sequence($sequence);
    # Module 2: Sequence Manipulation
    my $reverse_result;
    my $complement_result;
    my $reverse_complement_result;
    # Module 3: Codon & Protein Analysis
    my $codon_result;
    my $codon_count_result;
    my $protein_result;
    # Module 4: Six-Frame ORF Detection
    my $orf_result;
    if ($validation->{valid} && $validation->{analysis_eligible})
    {
        # Module 2
        $reverse_result = CodeOn::Sequence::reverse_sequence(
            $validation->{sequence},
            $validation->{analysis_eligible}
        );
        $complement_result = CodeOn::Sequence::complement_sequence(
            $validation->{sequence},
            $validation->{analysis_eligible}
        );
        $reverse_complement_result = CodeOn::Sequence::reverse_complement(
            $validation->{sequence},
            $validation->{analysis_eligible}
        );
        # Module 3: Identify codons
        $codon_result = CodeOn::Sequence::identify_codons(
            $validation->{sequence},
            $validation->{analysis_eligible}
        );
        # Module 3: Count codons
        $codon_count_result = CodeOn::Sequence::count_codons(
            $codon_result->{codons},
            $validation->{analysis_eligible}
        );
        # Module 3: Translate codons
        $protein_result = CodeOn::Sequence::translate_sequence(
            $codon_result->{codons},
            $validation->{analysis_eligible}
        );
        # Module 4: Six-Frame ORF Detection
        $orf_result = CodeOn::Sequence::find_six_frame_orfs(
            $validation->{sequence},
            $validation->{analysis_eligible},
            $validation->{type}
        );
    }
    $self->render(
        template                  => 'analysis/index',
        sequence                  => $sequence,
        validation                => $validation,
        reverse_result            => $reverse_result,
        complement_result         => $complement_result,
        reverse_complement_result => $reverse_complement_result,
        codon_result              => $codon_result,
        codon_count_result        => $codon_count_result,
        protein_result            => $protein_result,
        orf_result                => $orf_result
    );
}
1;
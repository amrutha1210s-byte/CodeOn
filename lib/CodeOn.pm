package CodeOn;
use Mojo::Base 'Mojolicious', -signatures;
sub startup ($self)
{
    # Load local configuration only when the file exists
    my $config = -e 'code_on.yml'
        ? $self->plugin('NotYAMLConfig')
        : {};
    # Use deployment secret or local configuration secret
    my $secrets = $ENV{NUCLEOVERSE_SECRET}
        ? [$ENV{NUCLEOVERSE_SECRET}]
        : $config->{secrets};
    die "Application secret is not configured"
        unless $secrets && @$secrets;
    $self->secrets($secrets);
    # Router
    my $r = $self->routes;
    $r->get('/')->to('Example#welcome');
    $r->get('/analysis')->to('Example#analysis');
    $r->post('/analysis')->to('Example#analyze');
}
1;
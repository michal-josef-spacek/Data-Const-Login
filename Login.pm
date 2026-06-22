package Data::Const::Login;

use base qw(Data::Const);
use strict;
use warnings;

use Class::Utils qw(set_params split_params);
use Data::Const::HashType;
use Data::Login 0.05;
use DateTime;
use Digest;
use English;
use Error::Pure qw(err);
use Mo::utils 0.08 qw(check_isa);
use Mo::utils::Hash qw(check_hash check_hash_keys);
use Readonly;

Readonly::Scalar our $USER => 'demo';
Readonly::Scalar our $PASSWORD => 'demo';

our $VERSION = 0.02;

# Constructor.
sub new {
	my ($class, @params) = @_;

	my ($object_params_ar, $other_params_ar) = split_params(
		['input_data_struct'], @params);
	my $self = $class->SUPER::new(@{$other_params_ar});

	# Input data structure.
	$self->{'input_data_struct'} = {
		'hash_type' => Data::Const::HashType->new->data,
	};

	# Process params.
	set_params($self, @{$object_params_ar});

	# Check 'input_data_struct'.
	check_hash($self, 'input_data_struct');
	check_hash_keys($self, 'input_data_struct', 'hash_type');
	check_isa($self->{'input_data_struct'}, 'hash_type', 'Data::HashType');

	return $self;
}

sub data {
	my $self = shift;

	my $hash_type = $self->{'input_data_struct'}->{'hash_type'};
	my $password_hash = eval {
		Digest->new($hash_type->name)->add($PASSWORD)->hexdigest;
	};
	if ($EVAL_ERROR) {
		err "Cannot use hash type '".$hash_type->name."'.",
			'Error', $EVAL_ERROR,
		;
	}
	my $login = Data::Login->new(
		'hash_type' => $hash_type,
		'id' => 1,
		'login_name' => $USER,
		'password_hash' => $password_hash,
		'valid_from' => DateTime->now,
	);

	return $login;
}

1;

__END__

=encoding utf8

=head1 NAME

Data::Const::Login - Constant data for Data::Login.

=head1 SYNOPSIS

 use Data::Const::Login;

 my $obj = Data::Const::Login->new(%params);
 my $login = $obj->data;

=head1 DESCRIPTION

This module provides constant login data as a L<Data::Login> instance.
By default it returns a demo login with a password hash created from the
configured hash type.

=head1 METHODS

=head2 C<new>

 my $obj = Data::Const::Login->new(%params);

Constructor.

=over 8

=item * C<input_data_struct>

Input data structure for processing. Only valid key is C<hash_type>.

Default value is hash reference with key C<hash_type> containing the result of
L<Data::Const::HashType/data>.

=back

Returns instance of object.

=head2 C<data>

 my $login = $obj->data;

Get demo data login structure.

Returns L<Data::Login> instance.

=head1 ERRORS

 new():
         From Class::Utils::set_params():
                 Unknown parameter '%s'.

         From Mo::utils::Hash:
                 Parameter 'input_data_struct' must be a hash.
                         Value: %s
                         Reference: %s
                 Parameter 'input_data_struct' doesn't contain keys ('hash_type').

         From Mo::utils:
                 Parameter 'hash_type' must be a 'Data::HashType' object.
                         Value: %s
                         Reference: %s

 data():
         Cannot use hash type '%s'.
                 Error: %s

=head1 EXAMPLES

=head2 EXAMPLE

=for comment filename=get_constant_login.pl

 use strict;
 use warnings;

 use Data::Const::Login;

 my $obj = Data::Const::Login->new;
 my $login = $obj->data;

 print 'Login name: '.$login->login_name."\n";
 print 'Hash type: '.$login->hash_type->name."\n";

 # Output:
 # Login name: demo
 # Hash type: SHA-512

=head1 DEPENDENCIES

L<Class::Utils>,
L<Data::Const>,
L<Data::Const::HashType>,
L<Data::Login>,
L<DateTime>,
L<Digest>,
L<English>,
L<Error::Pure>,
L<Mo::utils>,
L<Mo::utils::Hash>,
L<Readonly>.

=head1 SEE ALSO

=over

=item L<Data::Const>

Abstract base class for constant data objects.

=item L<Data::Login>

Data object returned by the C<data> method.

=back

=head1 REPOSITORY

L<https://github.com/michal-josef-spacek/Data-Const-Login>

=head1 AUTHOR

Michal Josef Špaček L<mailto:skim@cpan.org>

L<http://skim.cz>

=head1 LICENSE AND COPYRIGHT

© 2025 Michal Josef Špaček

BSD 2-Clause License

=head1 VERSION

0.02

=cut

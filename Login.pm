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

our $VERSION = 0.01;

# Constructor.
sub new {
	my ($class, @params) = @_;

	my ($object_params_ar, $other_params_ar) = split_params(
		['input_data_struct', 'output_isa'], @params);
	my $self = $class->SUPER::new(@{$other_params_ar},
		'output_isa' => 'Data::Login');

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

sub _data {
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

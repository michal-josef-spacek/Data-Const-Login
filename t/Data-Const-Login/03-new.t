use strict;
use warnings;

use Data::Const::Login;
use Test::More 'tests' => 2;
use Test::NoWarnings;

# Test.
my $obj = Data::Const::Login->new;
isa_ok($obj, 'Data::Const::Login');

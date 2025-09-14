use strict;
use warnings;

use Data::Const::Login;
use Test::More 'tests' => 2;
use Test::NoWarnings;

# Test.
my $obj = Data::Const::Login->new;
my $ret = $obj->data;
isa_ok($ret, 'Data::Login');

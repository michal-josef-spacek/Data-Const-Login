#!/usr/bin/env perl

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
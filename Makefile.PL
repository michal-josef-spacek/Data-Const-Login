use lib '.';
use strict;
use warnings;

use inc::Module::Install;

# Definition.
abstract 'Constant data for Data::Login.';
author 'Michal Josef Spacek <skim@cpan.org>';
author_requires 'English' => 0;
author_requires 'File::Object' => 0.05;
author_requires 'Test::More' => 0;
author_requires 'Test::NoWarnings' => 0;
author_requires 'Test::Pod' => 0;
author_requires 'Test::Pod::Coverage' => 0;
license 'bsd';
name 'Data-Const-Login';
perl_version 5.006002;
readme_from 'Login.pm';
recursive_author_tests('xt');
requires 'Class::Utils' => 0;
requires 'Data::Const' => 0.02;
requires 'Data::Const::HashType' => 0;
requires 'Data::Login' => 0.05;
requires 'DateTime' => 0;
requires 'Digest' => 0;
requires 'English' => 0;
requires 'Error::Pure' => 0;
requires 'Mo::utils' => 0.08;
requires 'Mo::utils::Hash' => 0;
requires 'Readonly' => 0;
resources 'bugtracker' => 'https://github.com/michal-josef-spacek/Data-Const-Login/issues';
resources 'homepage' => 'https://github.com/michal-josef-spacek/Data-Const-Login';
resources 'repository' => 'git://github.com/michal-josef-spacek/Data-Const-Login';
test_requires 'Test::More' => 0;
test_requires 'Test::NoWarnings' => 0;
tests_recursive;
version '0.01';

# Run.
WriteAll();

#!/usr/bin/perl
use strict;
use warnings;
use Test::More tests => 23;
use Test::Exception;

use ATLib::Std;

#1
my $class = 'ATLib::DBI::SQLite::Connection';
use_ok($class);

#2
my $db_file_path = ATLib::Std::String->from('./10_ATLib_DBI_SQLite_Connection.sqlite');
my $instance = $class->create($db_file_path);
isa_ok($instance, $class);

#3
is($instance->database_file_path, $db_file_path);

#4
is($instance->type_name, $class);

#5
is($instance->state, $class->STATE_CLOSE);

#6
ok(!$instance->in_transaction);

#7
my $message = 'the connection was closed.';
throws_ok { $instance->begin_transaction(); } qr/$message/, 'Cannot begin a transaction because the connection is not opened.';

#8
throws_ok { $instance->commit(); } qr/$message/, 'Cannot commit a transaction because the connection is not opened.';

#9
throws_ok { $instance->rollback(); } qr/$message/, 'Cannot rollback a transaction because the connection is not opened.';

#10
$instance->close();
ok(!$instance->in_transaction);

#11
is($instance->state, $class->STATE_CLOSE);

#12
$instance->open();
is($instance->state, $class->STATE_OPEN);

#13
ok(!$instance->in_transaction);

#14
my $db_file_is_exists = ATLib::Std::Bool->false;
if (-e $db_file_path)
{
    $db_file_is_exists = ATLib::Std::Bool->true;
}
ok($db_file_is_exists);

#15
$message = 'connection is already opened or connection string is not specified.';
throws_ok { $instance->open(); } qr/$message/, 'Cannot re-open the connection.';

#16
$instance->begin_transaction();
ok($instance->in_transaction);

#17
$instance->rollback();
ok(!$instance->in_transaction);

#18
$message = "The transaction was commited or rollback, or the connection was closed.";
throws_ok { $instance->commit(); } qr/$message/, 'Cannot commit a transaction because the connection is not opened.';

#19
throws_ok { $instance->rollback(); } qr/$message/, 'Cannot rollback a transaction because the connection is not opened.';

#20
$instance->begin_transaction();
ok($instance->in_transaction);

#21
$instance->commit();
ok(!$instance->in_transaction);

#22
throws_ok { $instance->commit(); } qr/$message/, 'Cannot commit a transaction because the connection is not opened.';

#23
throws_ok { $instance->rollback(); } qr/$message/, 'Cannot rollback a transaction because the connection is not opened.';

done_testing();
__END__

#!/usr/bin/perl
use strict;
use warnings;
use Test::More tests => 9;
use Test::Exception;

use ATLib::Std;
use ATLib::DBI::SQLite::Connection;

#1
my $class = 'ATLib::DBI::SQLite::Command';
use_ok($class);

#2
my $db_file_path = ATLib::Std::String->from('./20_ATLib_DBI_SQLite_Command.sqlite');
my $conn = ATLib::DBI::SQLite::Connection->create($db_file_path);
$conn->open();
my $instance = $conn->create_command();
isa_ok($instance, $class);

#3
my $message = ATLib::Std::String->from('Connection is not specified, Or connection is not opened yet');
$conn->close();
throws_ok { $instance->execute_non_query(); } qr/$message/, 'Cannot execute command because the connection is not opened.';

#4
$conn = undef;
throws_ok { $instance->execute_non_query(); } qr/$message/, 'Cannot execute command because the connection is not opened.';

#5
$message = ATLib::Std::String->from('Command text is not specified');
$conn = ATLib::DBI::SQLite::Connection->create($db_file_path);
$conn->open();
$instance = $conn->create_command();
my $sql = ATLib::Std::String->from('');
$instance->command_text($sql);
throws_ok { $instance->execute_non_query(); } qr/$message/, 'Cannot execute command because the command is not specified.';

#6
$message = ATLib::Std::String->from('Fail to prepare SQL statement');
$sql = ATLib::Std::String->from('abcdefg');
$instance->command_text($sql);
throws_ok { $instance->execute_non_query(); } qr/$message/, 'Cannot execute command because the command is illegal.';

#7
$sql = ATLib::Std::String->from(q{
CREATE TABLE T_COMMAND
(
  ID   NUMERIC NOT NULL
 ,NAME TEXT
 ,CONSTRAINT T_COMMAND_PK PRIMARY KEY ( ID )
)
});
$instance->command_text($sql);
my $num_affect_rows = $instance->execute_non_query();
is($num_affect_rows, 0);

#8
$conn->begin_transaction();
$sql = ATLib::Std::String->from(q{
INSERT INTO T_COMMAND
(
  ID
 ,NAME
)
VALUES
(
  \ID\
 ,\NAME\
)
});
$instance->command_text($sql);
$instance->parameters->add("ID", ATLib::DBI::Parameter->DB_TYPE_DECIMAL, ATLib::Std::Int->from(9));
$instance->parameters->add("NAME", ATLib::DBI::Parameter->DB_TYPE_STRING, ATLib::Std::String->from('The command of INSERT!'));
$num_affect_rows = $instance->execute_non_query();
is($num_affect_rows, 1);

#9
$sql = ATLib::Std::String->from(q{
SELECT
  COUNT(*) CNT
FROM
  T_COMMAND TC
WHERE
  TC.ID = \ID\
});
$instance->parameters->clear();
$instance->parameters->add("ID", ATLib::DBI::Parameter->DB_TYPE_DECIMAL, ATLib::Std::Int->from(9));
$instance->command_text($sql);
my $reader = $instance->execute_reader();
isa_ok($reader, "ATLib::DBI::SQLite::Reader");

$conn->commit();

done_testing();
__END__

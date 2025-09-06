#!/usr/bin/perl
use strict;
use warnings;
use Test::More tests => 49;
use Test::Exception;

use ATLib::Std;
use ATLib::DBI::SQLite::Connection;

#1
my $class = 'ATLib::DBI::SQLite::Reader';
use_ok($class);

# Prepare Table for Unit test
my $db_file_path = ATLib::Std::String->from('./30_ATLib_DBI_SQLite_Reader.sqlite');
my $conn = ATLib::DBI::SQLite::Connection->create($db_file_path);
$conn->open();
my $sql = ATLib::Std::String->from(q{
CREATE TABLE T_READER
(
  ID           NUMERIC NOT NULL
 ,NAME         TEXT
 ,NUMBER_VALUE NUMERIC
 ,STRING_VALUE TEXT
 ,CONSTRAINT T_READER_PK PRIMARY KEY (ID)
)
});

my $cmd = $conn->create_command();
$cmd->command_text($sql);
$cmd->execute_non_query();

$conn->begin_transaction();
$sql = ATLib::Std::String->from(q{
INSERT INTO T_READER
(
  ID
 ,NAME
 ,NUMBER_VALUE
 ,STRING_VALUE
)
VALUES
(
  \ID\
 ,\NAME\
 ,\NUMBER_VALUE\
 ,\STRING_VALUE\
)
});
$cmd->command_text($sql);
$cmd->parameters->add("ID", ATLib::DBI::Parameter->DB_TYPE_DECIMAL, ATLib::Std::Int->from(1));
$cmd->parameters->add("NAME", ATLib::DBI::Parameter->DB_TYPE_STRING, ATLib::Std::String->from('#1'));
$cmd->parameters->add("NUMBER_VALUE", ATLib::DBI::Parameter->DB_TYPE_DECIMAL, undef);
$cmd->parameters->add("STRING_VALUE", ATLib::DBI::Parameter->DB_TYPE_STRING, undef);
$cmd->execute_non_query();

$cmd->parameters->clear();
$cmd->parameters->add("ID", ATLib::DBI::Parameter->DB_TYPE_DECIMAL, ATLib::Std::Int->from(2));
$cmd->parameters->add("NAME", ATLib::DBI::Parameter->DB_TYPE_STRING, ATLib::Std::String->from('#2'));
$cmd->parameters->add("NUMBER_VALUE", ATLib::DBI::Parameter->DB_TYPE_DECIMAL, ATLib::Std::Int->from(0));
$cmd->parameters->add("STRING_VALUE", ATLib::DBI::Parameter->DB_TYPE_STRING, undef);
$cmd->execute_non_query();

$cmd->parameters->clear();
$cmd->parameters->add("ID", ATLib::DBI::Parameter->DB_TYPE_DECIMAL, ATLib::Std::Int->from(3));
$cmd->parameters->add("NAME", ATLib::DBI::Parameter->DB_TYPE_STRING, ATLib::Std::String->from('#3'));
$cmd->parameters->add("NUMBER_VALUE", ATLib::DBI::Parameter->DB_TYPE_DECIMAL, ATLib::Std::Int->from(1));
$cmd->parameters->add("STRING_VALUE", ATLib::DBI::Parameter->DB_TYPE_STRING, undef);
$cmd->execute_non_query();

$cmd->parameters->clear();
$cmd->parameters->add("ID", ATLib::DBI::Parameter->DB_TYPE_DECIMAL, ATLib::Std::Int->from(4));
$cmd->parameters->add("NAME", ATLib::DBI::Parameter->DB_TYPE_STRING, ATLib::Std::String->from('#4'));
$cmd->parameters->add("NUMBER_VALUE", ATLib::DBI::Parameter->DB_TYPE_DECIMAL, ATLib::Std::Int->from(-125));
$cmd->parameters->add("STRING_VALUE", ATLib::DBI::Parameter->DB_TYPE_STRING, undef);
$cmd->execute_non_query();

$cmd->parameters->clear();
$cmd->parameters->add("ID", ATLib::DBI::Parameter->DB_TYPE_DECIMAL, ATLib::Std::Int->from(5));
$cmd->parameters->add("NAME", ATLib::DBI::Parameter->DB_TYPE_STRING, ATLib::Std::String->from('#5'));
$cmd->parameters->add("NUMBER_VALUE", ATLib::DBI::Parameter->DB_TYPE_DECIMAL, ATLib::Std::Number->from(1.125));
$cmd->parameters->add("STRING_VALUE", ATLib::DBI::Parameter->DB_TYPE_STRING, undef);
$cmd->execute_non_query();

$cmd->parameters->clear();
$cmd->parameters->add("ID", ATLib::DBI::Parameter->DB_TYPE_DECIMAL, ATLib::Std::Int->from(6));
$cmd->parameters->add("NAME", ATLib::DBI::Parameter->DB_TYPE_STRING, ATLib::Std::String->from('#6'));
$cmd->parameters->add("NUMBER_VALUE", ATLib::DBI::Parameter->DB_TYPE_DECIMAL, undef);
$cmd->parameters->add("STRING_VALUE", ATLib::DBI::Parameter->DB_TYPE_STRING, ATLib::Std::String->from('Hello, reader!!'));
$cmd->execute_non_query();

$conn->commit();

#2
$sql = ATLib::Std::String->from(q{
SELECT
  ID
 ,NAME
 ,NUMBER_VALUE
 ,STRING_VALUE
FROM
  T_READER TR
WHERE
  TR.ID >  \P_ID\
ORDER BY
  TR.ID ASC
});
$cmd->command_text($sql);
$cmd->parameters->clear();
$cmd->parameters->add("P_ID", ATLib::DBI::Parameter->DB_TYPE_DECIMAL, ATLib::Std::Int->from(7));
my $reader = $cmd->execute_reader();
isa_ok($reader, $class);

#3
ok($reader->is_closed);

#4
ok(!$reader->has_rows);

#5
my $exists_row = $reader->read();
ok(!$exists_row);

#6
$cmd->parameters->clear();
$cmd->parameters->add("P_ID", ATLib::DBI::Parameter->DB_TYPE_DECIMAL, ATLib::Std::Int->from(0));
$reader = $cmd->execute_reader();
ok($reader->has_rows);

#7 Read row where ID = 1
$exists_row = $reader->read();
ok($exists_row);

#8
ok(!$reader->is_closed);

#9
is($reader->get_int('ID'), 1);

#10
ok($reader->get_bool('ID'));

#11
ok(!$reader->is_db_null('ID'));

#12
isa_ok($reader->get_string('NAME'), 'ATLib::Std::String');

#13
is($reader->get_string('NAME'), '#1');

#14
ok($reader->is_db_null('NUMBER_VALUE'));

#15
my $message = ATLib::Std::String->from('The specified method invalids to this column type');
throws_ok { $reader->get_number('NUMBER_VALUE'); } qr/$message/, 'Confirm null before read column value.';

#16
ok($reader->is_db_null('STRING_VALUE'));

#17
throws_ok { $reader->get_string('STRING_VALUE'); } qr/$message/, 'Confirm null before read column value.';

#18 Read row where ID = 2
$exists_row = $reader->read();
ok($exists_row);

#19
ok(!$reader->is_closed);

#20
isa_ok($reader->get_int('ID'), 'ATLib::Std::Int');

#21
is($reader->get_int('ID'), 2);

#22
isa_ok($reader->get_int('NUMBER_VALUE'), 'ATLib::Std::Number');

#23
ok(!$reader->get_bool('NUMBER_VALUE'));

#24
ok(!$reader->is_db_null('NUMBER_VALUE'));

#25
is($reader->get_number('NUMBER_VALUE'), 0);

#26
ok($reader->is_db_null('STRING_VALUE'));

#27 Read row where ID = 3
$exists_row = $reader->read();
ok($exists_row);

#28
is($reader->get_int(ATLib::Std::String->from('ID')), 3);

#29
is($reader->get_number(ATLib::Std::String->from('NUMBER_VALUE')), 1);

#30
ok($reader->is_db_null(ATLib::Std::String->from('STRING_VALUE')));

#31 Read row where ID = 4
$exists_row = $reader->read();
ok($exists_row);

#32
is($reader->get_int('ID'), 4);

#33
is($reader->get_int('NUMBER_VALUE'), -125);

#34
is($reader->get_number('NUMBER_VALUE'), -125);

#35
ok($reader->is_db_null('STRING_VALUE'));

#36 Read row where ID = 5
$exists_row = $reader->read();
ok($exists_row);

#37
is($reader->get_int('ID'), 5);

#38
is($reader->get_number('NUMBER_VALUE'), 1.125);

#39
ok($reader->is_db_null('STRING_VALUE'));

#40 Read row where ID = 6
$exists_row = $reader->read();
ok($exists_row);

#41
is($reader->get_int('ID'), 6);

#42
ok($reader->is_db_null('NUMBER_VALUE'));

#43
isa_ok($reader->get_string('STRING_VALUE'), 'ATLib::Std::String');

#44
is($reader->get_string('STRING_VALUE'), "Hello, reader!!");

#45 Read row when not exists row
$exists_row = $reader->read();
ok(!$exists_row);

#46
$message = ATLib::Std::String->from('Reader read all of rows, Or Not call read\(\) yet');
throws_ok { $reader->is_db_null('ID'); } qr/$message/, 'Confirm EOF before check column value.';

#47
throws_ok { $reader->get_int('ID'); } qr/$message/, 'Confirm EOF before read column value.';

#48
throws_ok { $reader->get_number('NUMBER_VALUE'); } qr/$message/, 'Confirm EOF before read column value.';

#49
throws_ok { $reader->get_string('STRING_VALUE'); } qr/$message/, 'Confirm EOF before read column value.';

done_testing();
__END__

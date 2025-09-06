use strict;
use Test::More 0.98;

use_ok $_ for qw(
    ATLib::DBI::SQLite
    ATLib::DBI::SQLite::Connection
    ATLib::DBI::SQLite::Command
    ATLib::DBI::SQLite::Reader
    ATLib::DBI::SQLite::Adapter
);

done_testing;
__END__

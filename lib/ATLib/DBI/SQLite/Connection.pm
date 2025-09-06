package ATLib::DBI::SQLite::Connection;
use Mouse;
extends 'ATLib::DBI::Connection';

use ATLib::Std;
use ATLib::DBI::SQLite::Command;
use ATLib::DBI::ParameterList;

# Attributes
has 'database_file_path' => (is => 'ro', isa => 'ATLib::Std::String', required => 0, writer => '_set_database_file_path');

# Builder
sub BUILDARGS
{
    my ($class, $args_ref) = @_;
    $class->SUPER::BUILDARGS($args_ref);
    return $args_ref;
}

# Class Methods
sub create
{
    my $class = shift;
    my $database_file_path = shift;

    if (ATLib::Std::String->is_undef_or_empty($database_file_path))
    {
        ATLib::Std::Exception::Argument->new({
            message    => 'The argument $database_file_path is not specified.',
            param_name => '$database_file_path',
        })->throw();
    }

    my $conn_string = "dbi:SQLite:dbname=$database_file_path";
    my $instance = $class->SUPER::create($conn_string);
    $instance->_set__attr_of({AutoCommit => 1});
    $instance->_set_database_file_path($database_file_path);

    return $instance;
}

# Instance Methods
sub create_command
{
    my $self = shift;
    return ATLib::DBI::SQLite::Command->new({
        command_type => ATLib::DBI::Command->COMMAND_TYPE_TEXT,
        connection   => $self,
        parameters   => ATLib::DBI::ParameterList->_create(),
    });
}

__PACKAGE__->meta->make_immutable();
no Mouse;
1;
__END__

=encoding utf8

=head1 名前

ATLib::DBI::SQLite::Connection - SQLite クライアントセッション

=head1 バージョン

この文書は ATLib::DBI::SQLite version v0.4.0 について説明しています。

=head1 概要

    use ATLib::Std;
    use ATLib::DBI::SQLite;

    my $db_file_path = ATLib::Std::String->from('./Example.sqlite3');
    my $conn = ATLib::DBI::SQLite::Connection->create($db_file_path);

    $conn->open();

    $conn->begin_transaction();

    $conn->commit();
    # or
    $conn->rollback();

    $conn->close();

=head1 基底クラス

L<< ATLib::Std::Any >> E<lt>- L<< ATLib::DBI::Connection >>

=head1 コンストラクタ

=head2 C<< $instance = ATLib::DBI::SQLite::Connection->create($database_file_path); >>

$database_file_path のデータベースへ接続する ATLib::DBI::SQLite::Connectionを生成します。

=head1 プロパティ

=head2 C<< $state = $instance->state; >> -E<gt> L<< ATLib::Std::Int >>

データベースセッションの現在の状態を取得します。

=over 4

=item *

$class->STATE_CLOSE (0) データベースセッションは切断されています。

=item *

$class->STATE_OPEN (1) データベースセッションは接続されています。

=item *

$class->STATE_CONNECTING (2) データベースセッションは接続を試行中です。

=item *

$class->STATE_EXECUTING (4) データベースセッションはコマンドを実行中です。

=item *

$class->STATE_BROKEN (16) データベースセッションは接続が壊れています。

=back

=head2 C<< $connection_string = $instance->connection_string; >> -E<gt> L<< ATLib::Std::String >>

データベースセッションを確立する際に用いる接続文字列を取得します。

=head2 C<< $in_transaction = $instance->in_transaction; >> -E<gt> L<< ATLib::Std::Bool >>

このセッションにおいてトランザクション中かどうかを取得します。

=head1 インスタンスメソッド

=head2 C<< $instance->open(); >>

接続文字列 C<< connection_string >> で指定した情報を使って、データベースへの接続を行います。

すでに接続されている場合、または C<< connection_string >> が設定されていない場合は、
例外 C<< ATLib::Std::Exception::InvalidOperation >> をスローします。

また、接続が失敗した場合は例外 C<< ATLib::DBI::Exception >> をスローします。

=head2 C<< $instance->begin_transaction(); >>

トランザクションを開始します。

データベースへ接続していないか、またはすでにトランザクションが開始されている場合は、
例外 C<< ATLib::Std::Exception::InvalidOperation >> をスローします。

また、トランザクションの開始が失敗した場合は例外 C<< ATLib::DBI::Exception >> をスローします。

=head2 C<< $instance->commit(); >>

トランザクションを確定します。

データベースへ接続していないか、トランザクションが開始されていない場合は、
例外 C<< ATLib::Std::Exception::InvalidOperation >> をスローします。

また、トランザクションの確定が失敗した場合は例外 C<< ATLib::DBI::Exception >> をスローします。

=head2 C<< $instance->rollback(); >>

トランザクションを破棄します。

データベースへ接続していないか、トランザクションが開始されていない場合は、
例外 C<< ATLib::Std::Exception::InvalidOperation >> をスローします。

また、トランザクションの破棄が失敗した場合は例外 C<< ATLib::DBI::Exception >> をスローします。

=head2 C<< $cmd = $instance->create_command(); >> -E<gt> L<< ATLib::DBI::Command >>

本インスタンスのデータベース接続に関連付けられた L<< ATLib::DBI::Command >> を生成して返します。

=head2 C<< $instance->close(); >>

データベースへの接続を閉じます。

確定されていないトランザクションは破棄されます。

接続のクローズ処理が失敗した場合は、 C<< ATLib::DBI::Exception >> を生成してスローします。

=head1 AUTHOR

atdev01 E<lt>mine_t7 at hotmail.comE<gt>

=head1 COPYRIGHT AND LICENSE

Copyright (C) 2020-2025 atdev01.

This library is free software; you can redistribute it and/or modify
it under the same terms of the Artistic License 2.0. For details,
see the full text of the license in the file LICENSE.

=cut

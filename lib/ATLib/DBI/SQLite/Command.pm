package ATLib::DBI::SQLite::Command;
use Mouse;
extends 'ATLib::DBI::Command';

use ATLib::DBI::SQLite::Reader;

# Builder
sub BUILDARGS
{
    my ($class, $args_ref) = @_;
    $class->SUPER::BUILDARGS($args_ref);
    return $args_ref;
}

# Instance Methods
sub execute_reader
{
    my $self = shift;
    $self->SUPER::execute_reader();
    return ATLib::DBI::SQLite::Reader->new({_command => $self});
}

__PACKAGE__->meta->make_immutable();
no Mouse;
1;
__END__

=encoding utf8

=head1 名前

ATLib::DBI::SQLite::Command - SQL ステートメント

=head1 バージョン

この文書は ATLib::DBI::SQLite version v0.4.0 について説明しています。

=head1 概要

    use ATLib::Std;
    use ATLib::DBI::SQLite;

    my $db_file_path = ATLib::Std::String->from('./Example.sqlite3');
    my $conn = ATLib::DBI::SQLite::Connection->create($db_file_path);
    $conn->open();

    my $cmd = $conn->create_command();
    my $sql = ATLib::Std::String->from(q{
      INSERT INTO TABLE_A
      (
        ID
       ,VALUE
      )
      VALUES
      (
        1
       ,'TEST_VALUE'
    });

    my $cmd = $conn->create_command();
    my $sql = ATLib::Std::String->from(q{
      INSERT INTO TABLE_A
      (
        ID
       ,VALUE
      )
      VALUES
      (
        1
       ,'TEST_VALUE'
    });

    $cmd->command_text($sql);
    my $num_affected_rows = $cmd->execute_non_query();

    $sql = ATLib::Std::String->from(q{
      SELECT
        TA.ID
       ,TA.VALUE
      FROM
        TABLE_A TA
      WHERE
        TA.ID   = \P_ID\
    });

    $cmd->command_text($sql);
    $cmd->parameters->add('P_ID', ATLib::DBI::Parameter->DB_TYPE_DECIMAL, 1);
    my $reader = $cmd->execute_reader();

=head1 基底クラス

L<< ATLib::Std::Any >> E<lt>- L<< ATLib::DBI::Command >>

=head1 インターフェース

L<< ATLib::DBI::Role::Command >>

=head1 説明

ATLib::DBI::SQLite::Command は、SQL ステートメントを表す型です。

=head1 プロパティ

=head2 C<< $instance->command_type($command_type); >> -E<gt> L<< ATLib::Std::Int >>

プロパティ C<< $instance->command_text >> の解析方法を示す定数値を設定、または取得します。

=over 4

=item *

$class->COMMAND_TYPE_TEXT (1) SQL コマンド。既定値です。

=back

=head2 C<< $instance->command_text($command_text); >> -E<gt> L<< ATLib::Std::String >>

実行する SQL 文またはストアドプロシージャを設定、または取得します。

=head2 C<< $connection = $instance->connection; >> -E<gt> L<< ATLib::DBI::SQLite::Connection >>

SQL 文またはコマンドを実行する際に使用するセッションを取得します。

=head2 C<< $params = $instance->parameters; >> -E<gt> L<< ATLib::DBI::ParameterList >>

SQL 文またはストアドプロシージャのバインド変数のリストを取得します。バインド変数がある場合は、このリストに追加します。

=head1 インスタンスメソッド

=head2 C<< $num_affected_rows = $instance->execute_non_query(); >> -E<gt> L<< ATLib::Std::Int >>

C<< $instance->command_text >> を使用して SQL 文またはコマンドを実行して、影響を受けた行数を返します。

コマンドを実行できない場合、例外 L<< ATLib::Std::Exception::InvalidOperation >> が発生します。

コマンドが不正な場合、または実行に失敗した場合は、例外 L<< ATLib::DBI::Exception >> が発生します。

=head2 C<< $reader = $instance->execute_reader(); >> -E<gt> L<< ATLib::DBI::SQLite::Reader >>

C<< $instance->command_text >> で指定されたコマンドを実行して、L<< ATLib::DBI::SQLite::Reader >> オブジェクトを返します。

コマンドを実行できない場合、例外 L<< ATLib::Std::Exception::InvalidOperation >> が発生します。

=head2 C<< $instance->prepare(); >>

SQL 文またはコマンドを実行する前に内部的に呼び出されて、内部オブジェクトを初期化します。
このメソッドを手動で呼び出す必要はありません。

=head1 AUTHOR

atdev01 E<lt>mine_t7 at hotmail.comE<gt>

=head1 COPYRIGHT AND LICENSE

Copyright (C) 2020-2025 atdev01.

This library is free software; you can redistribute it and/or modify
it under the same terms of the Artistic License 2.0. For details,
see the full text of the license in the file LICENSE.

=cut

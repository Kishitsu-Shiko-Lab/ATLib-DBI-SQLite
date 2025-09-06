package ATLib::DBI::SQLite::Reader;
use Mouse;
extends 'ATLib::DBI::Reader';

# Builder
sub BUILDARGS
{
    my ($class, $args_ref) = @_;
    $class->SUPER::BUILDARGS($args_ref);
    return $args_ref;
}

# Instance Methods

__PACKAGE__->meta->make_immutable();
no Mouse;
1;
__END__

=encoding utf8

=head1 名前

ATLib::DBI::SQLite::Reader - 前方参照専用の表の行を読み取る

=head1 バージョン

この文書は ATLib::DBI::SQLite version v0.4.0 について説明しています。

=head1 概要

    use ATLib::Std;
    use ATLib::DBI::SQLite;

    my $db_file_path = ATLib::Std::String->from('./Example.sqlite3');
    my $conn = ATLib::DBI::SQLite::Connection->create($db_file_path);
    $conn->open();

    my $sql = ATLib::Std::String->from(q{
      SELECT
        TA.ID
       ,TA.VALUE
      FROM
        TABLE_A TA
      WHERE
        TA.ID   = \P_ID\
    });

    my $cmd = $conn->create_command();
    $cmd->command_text($sql);
    $cmd->parameters->add('P_ID', ATLib::DBI::Parameter->DB_TYPE_DECIMAL, 1);
    my $reader = $cmd->execute_reader();

=head1 基底クラス

L<< ATLib::Std::Any >> E<lt>- L<< ATLib::DBI::Reader >>

=head1 説明

ATLib::DBI::SQLite::Reader は、指定された SQL ステートメントから前方参照で行を読み取ります。

=head1 プロパティ

=head2 C<< $result = $instance->has_rows; >> -E<gt> L<< ATLib::Std::Bool >>

インスタンスに行が含まれているかどうかを示す値を返します。この値が現在の行の位置によって変化することはありません。

=head2 C<< $result = $instance->is_closed; >> -E<gt> L<< ATLib::Std::Bool >>

インスタンスがクローズ状態の場合は、C<< ATLib::Std::Bool->true >> を返します。
それ以外は、C<< ATLib::Std::Bool->false >> を返します。

=head2 C<< $value = $instance->item($column_name); >> -E<gt> L<< ATLib::Std::Collections::Dictionary >>E<lt>L<< ATLib::Std::String >>, L<< ATLib::Std::Maybe >>E<lt>L<< ATLib::Std::String >>E<gt>E<gt>

インスタンスの現在の行の列 $column_name を取得します。

=head1 インスタンスメソッド

=head2 C<< $result = $instance->read() >> -E<gt> L<< ATLib::Std::Bool >>

インスタンスの現在の行の次の行を読み取ります。
初期の行位置は、最初の行の前です。

次の行が存在する場合は、C<< ATLib::Std::Bool->true >> を返します。
それ以外は、C<< ATLib::Std::Bool->false >> を返します。

=head2 C<< $result = $instance->is_db_null($column_name) >> -E<gt> L<< ATLib::Std::Bool >>

列 $column_name が NULL の場合は、C<< ATLib::Std::Bool->true >> を返します。
それ以外は、C<< ATLib::Std::Bool->false >> を返します。

アクセッサ C<< $instance->get_xxxx($column_name) >> を呼び出す前に、本メソッドで NULL を確認してください。

=head2 C<< $value = $instance->get_bool($column_name) >> -E<gt> L<< ATLib::Std::Bool >>

列 $column_name の値をブール値で返します。
列値が 0 の場合は、C<< ATLib::Std::Bool->false >> を返します。
それ以外は、C<< ATLib::Std::Bool->false >> を返します。

呼び出し前に C<< $instance->is_db_null($column_name) >> で、NULL を確認してください。

=head2 C<< $value = $instance->get_int($column_name) >> -E<gt> L<< ATLib::Std::Int >>

列 $column_name の値を L<< ATLib::Std::Int >> 型で返します。

呼び出し前に C<< $instance->is_db_null($column_name) >> で、NULL を確認してください。

=head2 C<< $value = $instance->get_number($column_name) >> -E<gt> L<< ATLib::Std::Number >>

列 $column_name の値を L<< ATLib::Std::Number >> 型で返します。

呼び出し前に C<< $instance->is_db_null($column_name) >> で、NULL を確認してください。

=head2 C<< $value = $instance->get_string($column_name) >> -E<gt> L<< ATLib::Std::String >>

列 $column_name の値を L<< ATLib::Std::String >> 型で返します。

呼び出し前に C<< $instance->is_db_null($column_name) >> で、NULL を確認してください。

=head1 AUTHOR

atdev01 E<lt>mine_t7 at hotmail.comE<gt>

=head1 COPYRIGHT AND LICENSE

Copyright (C) 2020-2025 atdev01.

This library is free software; you can redistribute it and/or modify
it under the same terms of the Artistic License 2.0. For details,
see the full text of the license in the file LICENSE.

=cut

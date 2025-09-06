package ATLib::DBI::SQLite::Adapter;
use Mouse;
extends 'ATLib::DBI::Adapter';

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

ATLib::DBI::SQLite::Adapter - マトリクス構造にデータベースのデータを反映する

=head1 バージョン

この文書は ATLib::DBI::SQLite version v0.4.0 について説明しています。

=head1 概要

    use ATLib::Std::String;
    use ATLib::Data;
    use ATLib::DBI::SQLite;

    my $db_file_path = ATLib::Std::String->from('./Example.sqlite3');
    my $conn = ATLib::DBI::SQLite::Connection->create($db_file_path);
    $conn->open();

    my $cmd = $conn->create_command();
    my $sql = ATLib::Std::String->from(q{
      SELECT
        ID
       ,VALUE
      FROM
        TABLE_A
      WHERE
        ID =  \ID\
    });

    $cmd->command_text($sql);
    my $dt;
    my $adapter = ATLib::DBI::SQLite::Adapter->create($cmd);
    $dt = $adapter->fill();

=head1 説明

ATLib::DBI::SQLite::Adapter は、マトリクス構造にデータベースのデータを反映します。

=head1 基底クラス

L<< ATLib::Std::Any >> E<lt>- L<< ATLib::DBI::Adapter >>

=head1 インターフェース

L<< ATLib::DBI::Role::Adapter >>

=head1 コンストラクタ

=head2 C<< $instance = ATLib::DBI::SQLite::Adapter->create($command); >>

コマンド $command を使用する ATLib::DBI::Adapterを生成します。

=head1 プロパティ

=head2 C<< $command = $instance->command; >> -E<gt> L<< ATLib::DBI::Command >>

インスタンスに関連付けられたコマンドを取得します。

=head1 インスタンスメソッド

=head2 C<<  $dt = $instance-> fill(); >> -E<gt> L<< ATLib::Data:Table >>

インスタンスに関連付けられた $command を実行して、$dt (L<< ATLib::Data::Table >>) として返却します。

現在、レコードが存在しない場合は $dt にスキーマ情報は生成されません。

また、C<<$dt->columns->item($index)>> は使用できません。SELECT ステートメントとは異なる索引に対応するためです。

代わりに C<< $dt->columns->item($column_name) >> を使用してください。

=cut

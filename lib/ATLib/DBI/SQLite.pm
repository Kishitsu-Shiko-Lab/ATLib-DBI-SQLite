package ATLib::DBI::SQLite v0.4.0;
use 5.016_001;
use strict;
use warnings;

sub import
{
    use ATLib::DBI;
    use ATLib::DBI::SQLite::Connection;
    use ATLib::DBI::SQLite::Command;
    use ATLib::DBI::SQLite::Reader;
    use ATLib::DBI::SQLite::Adapter;
}

1;
__END__

=encoding utf-8

=head1 名前

ATLib::DBI::SQLite - ATLib 標準型システムに準拠した L<< Mouse >> による SQLite クライアントクラス

=head1 バージョン

この文書は ATLib::DBI::SQLite version v0.4.0 について説明しています。

=head1 概要

それぞれのクラスのドキュメントを参照してください。

=head1 説明

ATLib::DBI::SQLite は、Perl で SQLite データベースを操作するための .NET にインスパイアされた L<< Mouse >> による実装です。

=head1 クラス

=head2 L<< ATLib::DBI::SQLite::Connection >>

SQLite への接続を表す型です。

=head2 L<< ATLib::DBI::SQLite::Command >>

SQL ステートメントを表す型です。

=head2 L<< ATLib::DBI::SQLite::Reader >>

前方参照専用の表のレコードを読み取る型です。

=head2 L<< ATLib::DBI::SQLite::Adapter >>

マトリクス構造に表のデータを反映するための型です。

=head1 インストール方法

    $cpanm https://github.com/Kishitsu-Shiko-Lab/ATLib-Utils.git
    $cpanm https://github.com/Kishitsu-Shiko-Lab/ATLib-Std.git
    $cpanm https://github.com/Kishitsu-Shiko-Lab/ATLib-Data.git
    $cpanm DBD::SQLite
    $cpanm https://github.com/Kishitsu-Shiko-Lab/ATLib-DBI.git
    $cpanm https://github.com/Kishitsu-Shiko-Lab/ATLib-DBI-SQLite.git

    Or

    $cpm https://github.com/Kishitsu-Shiko-Lab/ATLib-DBI-SQLite.git

=head1 AUTHOR

atdev01 E<lt>mine_t7 at hotmail.comE<gt>

=head1 COPYRIGHT AND LICENSE

(C) 2020-2025 atdev01.

This library is free software; you can redistribute it and/or modify
it under the same terms of the Artistic License 2.0. For details,
see the full text of the license in the file LICENSE.

=cut

# 名前

ATLib::DBI::SQLite - ATLib 標準型システムに準拠した [Mouse](https://metacpan.org/pod/Mouse) による SQLite クライアントクラス

# バージョン

この文書は ATLib::DBI::SQLite version v0.4.0 について説明しています。

# 概要

それぞれのクラスのドキュメントを参照してください。

# 説明

ATLib::DBI::SQLite は、Perl で SQLite データベースを操作するための .NET にインスパイアされた [Mouse](https://metacpan.org/pod/Mouse) による実装です。

# クラス

## [ATLib::DBI::SQLite::Connection](https://metacpan.org/pod/ATLib%3A%3ADBI%3A%3ASQLite%3A%3AConnection)

SQLite への接続を表す型です。

## [ATLib::DBI::SQLite::Command](https://metacpan.org/pod/ATLib%3A%3ADBI%3A%3ASQLite%3A%3ACommand)

SQL ステートメントを表す型です。

## [ATLib::DBI::SQLite::Reader](https://metacpan.org/pod/ATLib%3A%3ADBI%3A%3ASQLite%3A%3AReader)

前方参照専用の表のレコードを読み取る型です。

## [ATLib::DBI::SQLite::Adapter](https://metacpan.org/pod/ATLib%3A%3ADBI%3A%3ASQLite%3A%3AAdapter)

マトリクス構造に表のデータを反映するための型です。

# インストール方法

    $cpanm https://github.com/Kishitsu-Shiko-Lab/ATLib-Utils.git
    $cpanm https://github.com/Kishitsu-Shiko-Lab/ATLib-Std.git
    $cpanm https://github.com/Kishitsu-Shiko-Lab/ATLib-Data.git
    $cpanm DBD::SQLite
    $cpanm https://github.com/Kishitsu-Shiko-Lab/ATLib-DBI.git
    $cpanm https://github.com/Kishitsu-Shiko-Lab/ATLib-DBI-SQLite.git

    Or

    $cpm https://github.com/Kishitsu-Shiko-Lab/ATLib-DBI-SQLite.git

# AUTHOR

atdev01 &lt;mine\_t7 at hotmail.com>

# COPYRIGHT AND LICENSE

(C) 2020-2025 atdev01.

This library is free software; you can redistribute it and/or modify
it under the same terms of the Artistic License 2.0. For details,
see the full text of the license in the file LICENSE.

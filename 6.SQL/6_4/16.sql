■ 要件説明について
『キャンセルした内容がキャンセル後に確認できること』ということから
キャンセルした注文情報を物理削除するのではなく、論理削除する旨が説明されていること

『注文のキャンセルができるようにする』
『注文全体をまとめてキャンセルすることも、注文中の製品単位でキャンセルすることもできること』
上記二つの条件からorder_info,order_itemの両方へ削除フラグを追加する旨が説明されていること

■ クエリの解説
要件説明の通り、二つのテーブルへdelete_flgというカラムを追加するクエリを作成した旨
また、フラグ値であることからboolean型を選択していること
※StringやInt系の型になっていないこと、PostgreSQLにはtinyintがないため、
　boolean以外の選択肢はなしとする

■ 実行クエリ
alter table order_info add column delete_flg boolean default false;
alter table order_item add column delete_flg boolean default false;

■ 実行結果
sql_education=# alter table order_info add column delete_flg boolean default false;
ALTER TABLE
sql_education=# alter table order_item add column delete_flg boolean default false;
ALTER TABLE

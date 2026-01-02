課題0

■ 実行クエリ
select current_database();

■ 実行結果
postgres=# select current_database();
 current_database
------------------
 postgres
(1 行)

■ 実行クエリ
select current_schema();

■ 実行結果
postgres=# select current_schema();
 current_schema
----------------
 public
(1 行)

■ 実行クエリ
select current_database(), current_schema();

■ 実行結果
postgres=# select current_database(), current_schema();
 current_database | current_schema
------------------+----------------
 postgres         | public
(1 行)
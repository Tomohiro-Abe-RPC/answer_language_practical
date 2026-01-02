■ 実行コマンド
\l

■ 実行結果
postgres=# \l
                                                                 データベース一覧
     名前      |  所有者  | エンコーディング | ロケールプロバイダー | 照合順序 | Ctype(変換演算子) | ロケール | ICUルール: |     アクセス権限
---------------+----------+------------------+----------------------+----------+-------------------+----------+------------+-----------------------
 postgres      | postgres | UTF8             | libc                 | C        | C                 |          |            |
  template0     | postgres | UTF8             | libc                 | C        | C                 |          |            | =c/postgres          +
               |          |                  |                      |          |                   |          |            | postgres=CTc/postgres
 template1     | postgres | UTF8             | libc                 | C        | C                 |          |            | =c/postgres          +
               |          |                  |                      |          |                   |          |            | postgres=CTc/postgres
(3 行)



■ 実行コマンド
create database sql_education;

■ 実行結果
postgres=# create database sql_education;
CREATE DATABASE



■ 実行コマンド
\l

■ 実行結果
postgres=# \l
                                                                 データベース一覧
     名前      |  所有者  | エンコーディング | ロケールプロバイダー | 照合順序 | Ctype(変換演算子) | ロケール | ICUルール: |     アクセス権限
---------------+----------+------------------+----------------------+----------+-------------------+----------+------------+-----------------------
 postgres      | postgres | UTF8             | libc                 | C        | C                 |          |            |
 sql_education | postgres | UTF8             | libc                 | C        | C                 |          |            |
 template0     | postgres | UTF8             | libc                 | C        | C                 |          |            | =c/postgres          +
               |          |                  |                      |          |                   |          |            | postgres=CTc/postgres
 template1     | postgres | UTF8             | libc                 | C        | C                 |          |            | =c/postgres          +
               |          |                  |                      |          |                   |          |            | postgres=CTc/postgres
(4 行)



■ 実行コマンド
\c sql_education

■ 実行結果
postgres-# \c sql_education
データベース"sql_education"にユーザー"postgres"として接続しました。



■ 実行コマンド
select current_database(), current_schema();

■ 実行結果
sql_education=# select current_database(), current_schema();
 current_database | current_schema
------------------+----------------
 sql_education    | public
(1 行)



■ 実行コマンド
\dn

■ 実行結果
sql_education=# \dn
        スキーマ一覧
  名前  |      所有者
--------+-------------------
 public | pg_database_owner
(1 行)



■ 実行コマンド
create schema sql_education;

■ 実行結果
postgres=# create schema sql_education;
CREATE SCHEMA



■ 実行コマンド
\dn

■ 実行結果
sql_education=# \dn
           スキーマ一覧
     名前      |      所有者
---------------+-------------------
 public        | pg_database_owner
 sql_education | postgres
(2 行)



■ 実行コマンド
set search_path to sql_education;

■ 実行結果
sql_education=# set search_path to sql_education;
SET



■ 実行コマンド
SELECT current_database(), current_schema();

■ 実行結果
sql_education=# SELECT current_database(), current_schema();
 current_database | current_schema
------------------+----------------
 sql_education    | sql_education
(1 行)

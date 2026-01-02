■ 実行コマンド
-- アカウント
create table account (
  account_id serial primary key, -- ユーザーID
  name character varying(50) not null -- ユーザー名
);

■ 実行結果
sql_education=# create table account (
sql_education(#   account_id serial primary key, -- ユーザーID
sql_education(#   name character varying(50) not null -- ユーザー名
sql_education(# );
CREATE TABLE



■ 実行コマンド
-- 製品
create table item (
  item_id serial primary key, -- 製品ID
  name character varing(50) not null, -- 製品名
  price integer not null -- 値段
);

■ 実行結果
sql_education=# create table item (
sql_education(#   item_id serial primary key, -- 製品ID
sql_education(#   name character varing(50) not null, -- 製品名
sql_education(#   price integer not null -- 値段
sql_education(# );
CREATE TABLE



■ 実行コマンド
-- 注文
create table order_info (
  order_info_id serial primary key, -- 注文ID
  order_date date not null, -- 注文日時
  account_id integer not null,
  foreign key (account_id) references account(account_id) on delete cascade
);

■ 実行結果
sql_education=# create table order_info (
sql_education(#   order_info_id serial primary key, -- 注文ID
sql_education(#   order_date date not null, -- 注文日時
sql_education(#   account_id integer not null,
sql_education(#   foreign key (account_id) references account(account_id) on delete cascade
sql_education(# );
CREATE TABLE



■ 実行コマンド
-- 注文製品
create table order_item (
  id serial primary key, -- 注文製品ID
  order_id integer not null,
  item_id integer not null,
  quantity int not null, -- 注文数
  foreign key (order_id) references order_info(order_info_id) on delete cascade,
  foreign key (item_id) references item(item_id) on delete restrict
);

■ 実行結果
sql_education=# create table order_item (
sql_education(#   id serial primary key, -- 注文製品ID
sql_education(#   order_id integer not null,
sql_education(#   item_id integer not null,
sql_education(#   quantity int not null, -- 注文数
sql_education(#   foreign key (order_id) references order_info(order_info_id) on delete cascade,
sql_education(#   foreign key (item_id) references item(item_id) on delete restrict
sql_education(# );
CREATE TABLE



■ 実行コマンド
\dt

■ 実行結果
sql_education=# \dt
              リレーション一覧
 スキーマ |    名前    |  タイプ  |  所有者
----------+------------+----------+----------
 public   | account    | テーブル | postgres
 public   | item       | テーブル | postgres
 public   | order_info | テーブル | postgres
 public   | order_item | テーブル | postgres
(4 行)

■ 要件説明について
『店舗の概念を追加する』ということから、
商品テーブル同様、店舗テーブルを用意しIDを使ったリレーションを設定することで
要件の実現ができることが説明されていること

『ユーザーは複数の店舗から複数の注文をできることを想定する』という条件から
order_infoに店舗IDを追加することで、複数の店舗への注文を取扱えることが説明されていること

■ クエリの解説
店舗テーブルの生成を行う
order_infoテーブルに店舗idを格納するためのstore_idカラムを追加する
既存データのことを考慮して、null制約を設けない
また、追加したカラムへforeign keyを設定する

■ 実行クエリ
create table store (
  store_id serial primary key, -- 店舗ID
  name character varying(50) not null -- 店舗名
);
alter table order_info add column store_id integer;
alter table order_info add foreign key (store_id) references store(store_id) on delete restrict;


■ 実行結果
sql_education=# create table store (
sql_education(#   store_id serial primary key, -- 店舗ID
sql_education(#   name character varying(50) not null -- 店舗名
sql_education(# );
CREATE TABLE
sql_education=# alter table order_info add column store_id integer;
ALTER TABLE
sql_education=# alter table order_info add foreign key (store_id) references store(store_id) on delete restrict;
ALTER TABLE
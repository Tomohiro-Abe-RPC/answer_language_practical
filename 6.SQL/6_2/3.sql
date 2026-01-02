■ 実行コマンド
insert into account(name) values('ac1');
insert into account(name) values('ac2');

■ 実行結果
sql_education=# insert into account(name) values('ac1');
INSERT 0 1

sql_education=# insert into account(name) values('ac2');
INSERT 0 1



■ 実行コマンド
select * from account;

■ 実行結果
sql_education=# select * from account;
 account_id | name
------------+------
          1 | ac1
          2 | ac2
(2 行)

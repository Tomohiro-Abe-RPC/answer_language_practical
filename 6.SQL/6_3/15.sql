■ 実行コマンド
begin;

■ 実行結果
postgres=# begin;
BEGIN
postgres=*#



■ 実行コマンド
insert into account(name) values('ac3'),('ac4');

■ 実行結果
postgres=*# insert into account(name) values('ac3'),('ac4');
INSERT 0 2



■ 実行コマンド
select * from account;

■ 実行結果
postgres=*# select * from account;
 account_id | name
------------+------
          1 | ac1
          2 | ac2
          5 | ac3
          6 | ac4
(4 行)



■ 実行コマンド
select * from account;

■ 実行結果
postgres=# select * from account;
 account_id | name
------------+------
          1 | ac1
          2 | ac2
(2 行)



■ 実行コマンド
commit;

■ 実行結果
postgres=*# commit;
COMMIT



■ 実行コマンド
select * from account;

■ 実行結果
postgres=# select * from account;
 account_id | name
------------+------
          1 | ac1
          2 | ac2
          5 | ac3
          6 | ac4
(4 行)

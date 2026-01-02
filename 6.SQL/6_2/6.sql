■ 実行コマンド
select * from account;

■ 実行結果
sql_education=# select * from account;
 account_id | name
------------+------
          1 | ac1
          2 | ac2
(2 行)



■ 実行コマンド
select * from item;

■ 実行結果
sql_education=# select * from item;
 item_id |      name      | price
---------+----------------+-------
       1 | 牛乳           |   198
       2 | 食パン         |   158
       3 | 卵             |   228
       4 | 米             |  1980
       5 | にんじん       |    58
       6 | バナナ         |   198
       7 | カップラーメン |   158
       8 | キャベツ       |   200
(8 行)



■ 実行コマンド
insert into order_info(account_id, order_date) values(1,'2024-12-30');
insert into order_info(account_id, order_date) values(1,'2025-01-20');
insert into order_info(account_id, order_date) values(2,'2024-12-31');
insert into order_info(account_id, order_date) values(2,'2025-01-20');
insert into order_info(account_id, order_date) values(2,'2025-04-01');

■ 実行結果
sql_education=# insert into order_info(account_id, order_date) values(1,'2024-12-30');
INSERT 0 1
sql_education=# insert into order_info(account_id, order_date) values(1,'2025-01-20');
INSERT 0 1
sql_education=# insert into order_info(account_id, order_date) values(2,'2024-12-31');
INSERT 0 1
sql_education=# insert into order_info(account_id, order_date) values(2,'2025-01-20');
INSERT 0 1
sql_education=# insert into order_info(account_id, order_date) values(2,'2025-04-01');
INSERT 0 1



■ 実行コマンド
select * from order_info;

■ 実行結果
sql_education=# select * from order_info;
 order_info_id | order_date | account_id
---------------+------------+------------
             1 | 2024-12-30 |          1
             2 | 2025-01-20 |          1
             3 | 2024-12-31 |          2
             4 | 2025-01-20 |          2
             5 | 2025-04-01 |          2
(5 行)



■ 実行コマンド
insert into order_item(order_id, item_id, quantity) values(1, 2, 2);
insert into order_item(order_id, item_id, quantity) values(1, 4, 1);
insert into order_item(order_id, item_id, quantity) values(1, 7, 2);
insert into order_item(order_id, item_id, quantity) values(2, 5, 4);
insert into order_item(order_id, item_id, quantity) values(2, 6, 5);
insert into order_item(order_id, item_id, quantity) values(2, 7, 6);
insert into order_item(order_id, item_id, quantity) values(3, 3, 10);
insert into order_item(order_id, item_id, quantity) values(3, 7, 5);
insert into order_item(order_id, item_id, quantity) values(3, 2, 5);
insert into order_item(order_id, item_id, quantity) values(4, 3, 10);
insert into order_item(order_id, item_id, quantity) values(4, 7, 1);
insert into order_item(order_id, item_id, quantity) values(4, 6, 2);
insert into order_item(order_id, item_id, quantity) values(5, 8, 5);
insert into order_item(order_id, item_id, quantity) values(5, 4, 2);
insert into order_item(order_id, item_id, quantity) values(5, 1, 2);

■ 実行結果
sql_education=# insert into order_item(order_id, item_id, quantity) values(1, 2, 2);
INSERT 0 1
sql_education=# insert into order_item(order_id, item_id, quantity) values(1, 4, 1);
INSERT 0 1
sql_education=# insert into order_item(order_id, item_id, quantity) values(1, 7, 2);
INSERT 0 1
sql_education=# insert into order_item(order_id, item_id, quantity) values(2, 5, 4);
INSERT 0 1
sql_education=# insert into order_item(order_id, item_id, quantity) values(2, 6, 5);
INSERT 0 1
sql_education=# insert into order_item(order_id, item_id, quantity) values(2, 7, 6);
INSERT 0 1
sql_education=# insert into order_item(order_id, item_id, quantity) values(3, 3, 10);
INSERT 0 1
sql_education=# insert into order_item(order_id, item_id, quantity) values(3, 7, 5);
INSERT 0 1
sql_education=# insert into order_item(order_id, item_id, quantity) values(3, 2, 5);
INSERT 0 1
sql_education=# insert into order_item(order_id, item_id, quantity) values(4, 3, 10);
INSERT 0 1
sql_education=# insert into order_item(order_id, item_id, quantity) values(4, 7, 1);
INSERT 0 1
sql_education=# insert into order_item(order_id, item_id, quantity) values(4, 6, 2);
INSERT 0 1
sql_education=# insert into order_item(order_id, item_id, quantity) values(5, 8, 5);
INSERT 0 1
sql_education=# insert into order_item(order_id, item_id, quantity) values(5, 4, 2);
INSERT 0 1
sql_education=# insert into order_item(order_id, item_id, quantity) values(5, 1, 2);
INSERT 0 1


■ 実行コマンド
select * from order_item;

■ 実行結果
sql_education=# select * from order_item;
 id | order_id | item_id | quantity
----+----------+---------+----------
 16 |        1 |       2 |        2
 17 |        1 |       4 |        1
 18 |        1 |       7 |        2
 19 |        2 |       5 |        4
 20 |        2 |       6 |        5
 21 |        2 |       7 |        6
 22 |        4 |       3 |       10
 23 |        4 |       7 |        5
 24 |        4 |       2 |        5
 25 |        5 |       3 |       10
 26 |        5 |       7 |        1
 27 |        5 |       6 |        2
 28 |        6 |       8 |        5
 29 |        6 |       4 |        2
 30 |        6 |       1 |        2
(15 行)

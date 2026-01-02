■ 実行コマンド
select order_date as "ac1の注文日付" from order_info where account_id = (select account_id from account where name = 'ac1');

■ 実行結果
sql_education=# select order_date as "ac1の注文日付" from order_info where account_id = (select account_id from account where name = 'ac1');
 ac1の注文日付
---------------
 2024-12-30
 2025-01-20
(2 行)

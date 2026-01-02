■ 実行コマンド
select count(order_info_id) as "注文数" from order_info where '2024-01-01' <= order_date and order_date < '2025-01-01';

■ 実行結果
sql_education=# select count(order_info_id) as "注文数" from order_info where '2024-01-01' <= order_date and order_date < '2025-01-01';
 注文数
--------
      2
(1 行)

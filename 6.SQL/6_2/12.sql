■ 実行コマンド
select order_item.order_id as "注文ID", sum(quantity * price) as "合計金額" from order_item left join item on item.item_id = order_item.item_id group by order_item.order_id order by 2 desc;

■ 実行結果
sql_education=# select order_item.order_id as "注文ID", sum(quantity * price) as "合計金額" from order_item left join item on item.item_id = order_item.item_id group by order_item.order_id order by 2 desc;
 注文ID | 合計金額
--------+----------
      6 |     5356
      4 |     3860
      5 |     2834
      1 |     2612
      2 |     2170
(5 行)

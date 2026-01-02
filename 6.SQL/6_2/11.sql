■ 実行コマンド
select item.name as "製品名", sum(order_item.quantity) as "注文合計数" from order_item left join item on item.item_id = order_item.item_id group by item.name order by 2 desc;

■ 実行結果
sql_education=# select item.name as "製品名", sum(order_item.quantity) as "注文合計数" from order_item left join item on item.item_id = order_item.item_id group by item.name order by 2 desc;
     製品名     | 注文合計数
----------------+------------
 卵             |         20
 カップラーメン |         14
 食パン         |          7
 バナナ         |          7
 キャベツ       |          5
 にんじん       |          4
 米             |          3
 牛乳           |          2
(8 行)

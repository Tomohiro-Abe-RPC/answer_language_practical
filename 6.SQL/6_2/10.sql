■ 実行コマンド
select order_id from order_item left join item on item.item_id = order_item.item_id where item.name = 'キャベツ' or item.name = 'にんじん';

■ 実行結果
sql_education=# select order_id from order_item left join item on item.item_id = order_item.item_id where item.name = 'キャベツ' or item.name = 'にんじん';
 order_id
----------
        2
        6
(2 行)

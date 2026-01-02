■ 実行コマンド
select
  account.account_id,
  account.name,
  sum(order_price.order_price)
from
  order_info
  left join
    account on order_info.account_id = account.account_id
  left join (
    select
      order_id,
      sum(quantity * price) as order_price
    from
      order_item
      left join item on item.item_id = order_item.item_id
    group by
      order_id
  ) order_price
  on order_price.order_id = order_info.order_info_id
group by
  account.account_id
order by
  account.account_id;

■ 実行結果
sql_education=# select
sql_education-#   account.account_id,
sql_education-#   account.name,
sql_education-#   sum(order_price.order_price)
sql_education-# from
sql_education-#   order_info
sql_education-#   left join
sql_education-#     account on order_info.account_id = account.account_id
sql_education-#   left join (
sql_education(#     select
sql_education(#       order_id,
sql_education(#       sum(quantity * price) as order_price
sql_education(#     from
sql_education(#       order_item
sql_education(#       left join item on item.item_id = order_item.item_id
sql_education(#     group by
sql_education(#       order_id
sql_education(#   ) order_price
sql_education-#   on order_price.order_id = order_info.order_info_id
sql_education-# group by
sql_education-#   account.account_id
sql_education-# order by
sql_education-#   account.account_id;
 account_id | name |  sum
------------+------+-------
          1 | ac1  |  4782
          2 | ac2  | 12050
(2 行)

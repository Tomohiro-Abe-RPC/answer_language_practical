■ 実行コマンド
select item_id as "製品ID", name as "製品名", price as "値段" from item where 200 > price order by price desc;

■ 実行結果
sql_education=# select item_id as "製品ID", name as "製品名", price as "値段" from item where 200 > price order by price desc;
 製品ID |     製品名     | 値段
--------+----------------+------
      1 | 牛乳           |  198
      6 | バナナ         |  198
      2 | 食パン         |  158
      7 | カップラーメン |  158
      5 | にんじん       |   58
(5 行)

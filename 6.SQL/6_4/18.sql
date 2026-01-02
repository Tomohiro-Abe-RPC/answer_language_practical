■ 要件説明について
『注文の状態を確認できるよう、ステータスを追加する』の条件から
order_infoにorder_statusカラムを追加して、このカラムでステータスを管理する。
ステータスの管理は
『ステータスは今後増えること、プログラムからの管理を想定し、管理しやすい方法を検討すること』
の条件からプログラム上で行うため、DB上ではコードで管理する
1:受注済
2:発注済
3:在庫確保済
4:処理済
※コードを直接日本語のStringで管理する想定でないこと

■ クエリの説明
int系の型で設定したstatusカラムをorder_infoに追加する。
order_infoにレコードを作成する際はステータスが受注済みで開始することから
デフォルトで1の指定をする旨が想定されていると好ましい

■ 実行クエリ
alter table order_info add column status smallint default 1;
※smallintないしintになっていること、bigintは不適

■ 実行結果
sql_education=# alter table order_info add column status smallint default 1;
ALTER TABLE
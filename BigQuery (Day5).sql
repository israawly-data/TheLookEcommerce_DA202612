SELECT ord.order_id,
       usr.first_name,
       usr.last_name,
       ord.status,
       CASE -->> Ada Kasus
           WHEN status = 'Complete' THEN 'Selesai'
           WHEN status = 'Shipped' THEN 'Dalam Pengiriman'
           WHEN status = 'Processing' THEN 'Diproses'
           WHEN status = 'Cancelled' THEN 'Dibatalkan'
       ELSE 'Lainnya' 
       END Order_Kategori
FROM `bigquery-public-data.thelook_ecommerce.orders` as ord
INNER JOIN `bigquery-public-data.thelook_ecommerce.users` as usr
ON ord.user_id = usr.id                                         
LIMIT 5

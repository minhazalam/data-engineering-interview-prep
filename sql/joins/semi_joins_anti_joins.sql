SELECT *
FROM sql_interview_prep.interview_prep.customers c
where not exists (select 1 from sql_interview_prep.interview_prep.orders o where c.customer_id = o.customer_id);

SELECT c.customer_id
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
)
  AND NOT EXISTS (
    SELECT 1
    FROM orders o
             JOIN payments p
                  ON p.order_id = o.order_id
    WHERE o.customer_id = c.customer_id
      AND p.payment_status = 'success'
);
select * from sql_interview_prep.interview_prep.payments;
select * from sql_interview_prep.interview_prep.orders;
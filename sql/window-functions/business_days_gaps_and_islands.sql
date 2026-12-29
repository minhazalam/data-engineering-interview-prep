SELECT *
FROM interview_prep.daily_sales
ORDER BY sales_date;

SELECT sales_date,
       revenue,
       EXTRACT(ISODOW FROM sales_date) AS day_number,
       TO_CHAR(sales_date, 'Day')      AS day_name
FROM interview_prep.daily_sales
ORDER BY sales_date;

SELECT table_schema,
       table_name
FROM information_schema.tables
WHERE table_schema = 'interview_prep'
  AND table_type = 'BASE TABLE'
ORDER BY table_name;

CREATE TABLE interview_prep.holiday_calendar
(
    holiday_date DATE PRIMARY KEY,
    holiday_name VARCHAR(100) NOT NULL
);

INSERT INTO interview_prep.holiday_calendar
    (holiday_date, holiday_name)
VALUES ('2024-01-01', 'New Year Holiday');


SELECT *
FROM interview_prep.holiday_calendar
ORDER BY holiday_date;


WITH sample_sales(sales_date, revenue) AS (VALUES (DATE '2024-01-02', 100),
                                                  (DATE '2024-01-03', 0),
                                                  (DATE '2024-01-05', 200),
                                                  (DATE '2024-01-08', 300),
                                                  (DATE '2024-01-09', 400))
SELECT calendar.calendar_date,
       case
           when s.sales_date is null then 'No'
           else 'Yes' end as has_sales
FROM generate_series(
             DATE '2024-01-01',
             DATE '2024-01-09',
             INTERVAL '1 day'
     ) AS calendar(calendar_date)
         left join sample_sales s on calendar.calendar_date::date = s.sales_date
where extract(isodow from calendar_date) < 6
  and not exists(select 1 from interview_prep.holiday_calendar h where h.holiday_date = calendar_date)
  and s.sales_date is null;


WITH sample_sales(sales_date, revenue) AS (VALUES (DATE '2024-01-02', 100),
                                                  (DATE '2024-01-03', 0),
                                                  (DATE '2024-01-05', 200),
                                                  (DATE '2024-01-09', 400)
                                                  ),
     business_calendar AS (SELECT calendar.calendar_date::date AS calendar_date
                           FROM generate_series(
                                        DATE '2024-01-01',
                                        DATE '2024-01-09',
                                        INTERVAL '1 day'
                                ) AS calendar(calendar_date)
                           WHERE EXTRACT(ISODOW FROM calendar.calendar_date) < 6
                             AND NOT EXISTS (SELECT 1
                                             FROM interview_prep.holiday_calendar h
                                             WHERE h.holiday_date = calendar.calendar_date::date)),
     calendar_with_sales AS (SELECT bc.calendar_date,
                                    s.sales_date
                             FROM business_calendar bc
                                      LEFT JOIN sample_sales s
                                                ON s.sales_date = bc.calendar_date),
     curr_prev_sales_check as (SELECT calendar_date,
                                      LAG(calendar_date) OVER (ORDER BY calendar_date)      AS previous_business_date,
                                      CASE WHEN sales_date IS NULL THEN 'No' ELSE 'Yes' END AS has_sales,
                                      LAG(
                                      CASE WHEN sales_date IS NULL THEN 'No' ELSE 'Yes' END
                                         ) OVER (ORDER BY calendar_date)                    AS previous_has_sales
                               FROM calendar_with_sales
                               ORDER BY calendar_date),
     island_assignment as (select calendar_date,
                                  has_sales,
                                  previous_has_sales,
                                  case
                                      when has_sales = 'No' and
                                           (previous_has_sales = 'Yes' or previous_has_sales is null) then 1
                                      else 0 end as is_new_island
                           from curr_prev_sales_check),
     island_results as (select calendar_date,
                               has_sales,
                               previous_has_sales,
                               is_new_island,
                               sum(is_new_island)
                               over (order by calendar_date rows between unbounded preceding and current row ) as island_id
                        from island_assignment)
select island_id,
       MIN(calendar_date) as gap_start_date,
       MAX(calendar_date) as gap_end_date,
       COUNT(*)           as missing_business_days
from island_results
where has_sales='No'
group by island_id;
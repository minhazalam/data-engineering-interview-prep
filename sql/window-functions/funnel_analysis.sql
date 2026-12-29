with user_funnel as (SELECT user_id,
                            max(case when event_type = 'view_product' then 1 else 0 end) as viewed_product,
                            max(case when event_type = 'add_to_cart' then 1 else 0 end)  as added_to_cart,
                            max(case when event_type = 'purchase' then 1 else 0 end)     as purchased,
                            MIN(CASE
                                    WHEN event_type = 'view_product'
                                        THEN event_time END)                             AS first_view_time,
                            MIN(CASE
                                    WHEN event_type = 'add_to_cart'
                                        THEN event_time END)                             AS first_cart_time,
                            MIN(CASE
                                    WHEN event_type = 'purchase'
                                        THEN event_time END)                             AS first_purchase_time
                     FROM interview_prep.activity_events
                     GROUP BY user_id),
     valid_cart AS (SELECT u.user_id,
                           MIN(e.event_time) AS first_valid_cart_time
                    FROM user_funnel u
                             JOIN interview_prep.activity_events e
                                  ON u.user_id = e.user_id
                    WHERE e.event_type = 'add_to_cart'
                      AND e.event_time > u.first_view_time
                    GROUP BY u.user_id),
     valid_purchase as (SELECT u.user_id,
                               MIN(e.event_time) AS first_valid_purchase_time
                        FROM valid_cart u
                                 JOIN interview_prep.activity_events e
                                      ON u.user_id = e.user_id
                        WHERE e.event_type = 'purchase'
                          AND e.event_time > u.first_valid_cart_time
                        GROUP BY u.user_id)
select count(first_view_time)                                                             as viewed_users,
       count(first_valid_cart_time)                                                       as cart_users,
       count(first_valid_purchase_time)                                                   as purchased_users,
       COUNT(first_valid_cart_time) * 100.0 / NULLIF(COUNT(first_view_time), 0)           as view_to_cart_conv_rate,
       count(first_valid_purchase_time) * 100.0 / nullif(count(first_valid_cart_time), 0) as cart_to_purchase_conv_rate,
       count(first_valid_purchase_time) * 100.0 / nullif(count(first_view_time), 0)       as overall_conversion_rate
from user_funnel
         LEFT JOIN valid_cart on user_funnel.user_id = valid_cart.user_id
         LEFT JOIN valid_purchase
                   ON valid_cart.user_id = valid_purchase.user_id
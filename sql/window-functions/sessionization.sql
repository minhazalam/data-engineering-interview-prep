with cte_1 as (select user_id,
                      event_id,
                      event_type,
                      event_time,
                      lag(event_time) over (partition by user_id order by event_time,event_id) as previous_event_time
               from sql_interview_prep.interview_prep.activity_events)
        ,
     cte_2 as (select a.*, a.event_time - a.previous_event_time as inactivity_gap from cte_1 a),
     session_assignment as (select a.*,
                                   case
                                       when a.previous_event_time is null or a.inactivity_gap > interval '30 min' then 1
                                       --when a.inactivity_gap <= interval '30 min' then 0
                                       else 0
                                       end as is_new_session
                            from cte_2 a),
     cte_final as (select a.*,
                          sum(a.is_new_session)
                          over (partition by user_id order by event_time rows between unbounded preceding and current row ) as session_id
                   from session_assignment a)
select user_id,
       session_id,
       min(event_time)                   as session_start_time,
       max(event_time)                   as session_end_time,
       count(*)                          as total_events,
       max(event_time) - min(event_time) as session_duration
from cte_final
group by user_id, session_id
ORDER BY user_id, session_id;
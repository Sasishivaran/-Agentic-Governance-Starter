
  create view "agentbank"."telemetry"."reasoning_efficiency__dbt_tmp"
    
    
  as (
    with base as (
    select *
    from "agentbank"."telemetry"."telemetry_base"
),

agg as (
    select
        session_id,
        count(*) as total_calls,
        sum(tokens_used) as total_tokens,
        avg(latency_ms) as avg_latency,
        sum(case when success then 1 else 0 end) as success_count,
        sum(case when not success then 1 else 0 end) as failure_count
    from base
    group by session_id
)

select
    session_id,
    total_calls,
    total_tokens,
    avg_latency,
    success_count,
    failure_count,
    case 
        when success_count = 0 then null
        else total_tokens::float / success_count
    end as tokens_per_success
from agg
  );
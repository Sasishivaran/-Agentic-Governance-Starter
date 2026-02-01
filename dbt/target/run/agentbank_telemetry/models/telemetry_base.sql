
  create view "agentbank"."telemetry"."telemetry_base__dbt_tmp"
    
    
  as (
    with raw as (
    select
        (value->>'session_id') as session_id,
        (value->>'timestamp')::timestamp as timestamp,
        (value->>'tool_name') as tool_name,
        (value->>'tokens_used')::int as tokens_used,
        (value->>'success')::boolean as success,
        (value->>'latency_ms')::int as latency_ms
    from "agentbank"."telemetry"."raw_logs"
)

select *
from raw
  );
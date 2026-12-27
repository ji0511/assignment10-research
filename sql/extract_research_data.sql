SELECT
    p.id AS plan_id,
    p.title AS plan_title,
    p.start_date,
    p.end_date,
    p.success_criteria,
    p.expected_minutes AS plan_expected_minutes,
    t.id AS task_id,
    t.title AS task_title,
    t.due_date,
    t.expected_minutes AS task_expected_minutes,
    t.status,
    er.started_at,
    er.ended_at,
    er.actual_minutes,
    er.blockage_reason
FROM public.t06_plans p
LEFT JOIN public.t06_tasks t
    ON t.plan_id = p.id
    AND t.deleted_at IS NULL
LEFT JOIN public.t06_execution_records er
    ON er.task_id = t.id
ORDER BY p.created_at, t.created_at, er.created_at;

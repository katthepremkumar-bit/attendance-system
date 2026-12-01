-- Attendly migration: one subject per teacher.
-- Run this in Supabase SQL Editor AFTER checking the duplicate report below.

-- 1) Check existing duplicate teacher assignments. If this returns rows,
-- unassign the extra subjects before continuing.
select teacher_id, count(*) as assigned_subjects,
       array_agg(name || ' (' || code || ')') as subjects
from public.subjects
where teacher_id is not null
group by teacher_id
having count(*) > 1;

-- 2) Enforce the rule at database level. This will fail safely if duplicates remain.
create unique index if not exists uq_subjects_one_subject_per_teacher
on public.subjects (teacher_id)
where teacher_id is not null;

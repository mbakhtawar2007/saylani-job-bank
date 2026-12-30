-- Job salary is optional and not fixed to any minimum amount
-- (2026-12-30, owner decision, replacing the PKR 41,700 floor from
-- migration 0041): while adding a job they can enter any amount, or
-- leave the salary blank. Drop the two floor check constraints; the
-- salary-order check (salary_min <= salary_max) stays.
ALTER TABLE "jobs" DROP CONSTRAINT IF EXISTS "jobs_salary_min_floor";--> statement-breakpoint
ALTER TABLE "jobs" DROP CONSTRAINT IF EXISTS "jobs_salary_max_floor";

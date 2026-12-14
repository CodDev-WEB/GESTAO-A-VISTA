-- Gestão à Vista: duas metas no mesmo mês (meta principal e meta desafio).
-- Cada plano tem suas próprias semanas, metas individuais (Meta, Super, Diamante) e bônus.
-- Seguro para executar mais de uma vez.

alter table public.goal_weeks add column if not exists plan text not null default 'principal';
do $$ begin
  if not exists (select 1 from pg_constraint where conname = 'goal_weeks_plan_check') then
    alter table public.goal_weeks add constraint goal_weeks_plan_check check (plan in ('principal', 'desafio'));
  end if;
end $$;
alter table public.goal_weeks drop constraint if exists goal_weeks_month_week_key;
do $$ begin
  if not exists (select 1 from pg_constraint where conname = 'goal_weeks_month_plan_week_key') then
    alter table public.goal_weeks add constraint goal_weeks_month_plan_week_key unique (month, plan, week_number);
  end if;
end $$;

-- Meta mensal e bônus da meta desafio (vazio = mês sem meta desafio).
alter table public.goals add column if not exists challenge_monthly_target numeric(14,2);
alter table public.goals add column if not exists challenge_bonus_meta numeric(14,2);
alter table public.goals add column if not exists challenge_bonus_super numeric(14,2);
alter table public.goals add column if not exists challenge_bonus_diamante numeric(14,2);

-- New Supabase projects no longer grant table access to the API roles by default.
-- RLS still decides which rows a signed-in user sees.
-- public.injects is left out for authenticated: learners read it only through get_my_injects().

grant usage on schema public to authenticated, service_role;

grant select, insert, update, delete on all tables in schema public to service_role;

grant select on
  public.organizations,
  public.scenarios,
  public.events,
  public.teams,
  public.members,
  public.submissions,
  public.team_progress,
  public.score_events,
  public.announcements
to authenticated;

grant execute on function
  public.my_org_ids(),
  public.my_team_ids(),
  public.is_facilitator(uuid)
to authenticated;

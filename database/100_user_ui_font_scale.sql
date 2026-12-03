alter table if exists user_ui_preferences
  add column if not exists font_scale integer;

do $$
begin
  if not exists (
    select 1
    from pg_constraint
    where conrelid = 'user_ui_preferences'::regclass
      and conname = 'user_ui_preferences_font_scale_check'
  ) then
    alter table user_ui_preferences
      add constraint user_ui_preferences_font_scale_check
      check (font_scale in (90, 100, 110, 125, 140, 150, 160));
  end if;
end $$;

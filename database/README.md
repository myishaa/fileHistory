# Recordkeeper PostgreSQL Database

This folder contains the PostgreSQL schema for the Recordkeeper app.

Run these files against a new PostgreSQL database:

```sh
psql "$DATABASE_URL" -f database/001_initial_schema.sql
psql "$DATABASE_URL" -f database/002_seed_defaults.sql
psql "$DATABASE_URL" -f database/003_auth_and_archive.sql
psql "$DATABASE_URL" -f database/004_yearly_division_allocations.sql
psql "$DATABASE_URL" -f database/005_financial_years.sql
psql "$DATABASE_URL" -f database/006_year_context.sql
psql "$DATABASE_URL" -f database/007_division_archive.sql
psql "$DATABASE_URL" -f database/008_division_merges.sql
psql "$DATABASE_URL" -f database/009_user_table_field_presets.sql
psql "$DATABASE_URL" -f database/010_table_field_preset_owner_keys.sql
psql "$DATABASE_URL" -f database/011_value_threshold_levels.sql
psql "$DATABASE_URL" -f database/012_year_selection_lock.sql
psql "$DATABASE_URL" -f database/013_indentors.sql
psql "$DATABASE_URL" -f database/014_bid_number.sql
psql "$DATABASE_URL" -f database/015_search_indexes.sql
psql "$DATABASE_URL" -f database/016_user_live_status_preferences.sql
psql "$DATABASE_URL" -f database/017_file_messages.sql
psql "$DATABASE_URL" -f database/018_message_workflow_controls.sql
psql "$DATABASE_URL" -f database/019_mmg_live_settings.sql
psql "$DATABASE_URL" -f database/020_drop_file_type.sql
psql "$DATABASE_URL" -f database/021_ir_milestone_dates.sql
psql "$DATABASE_URL" -f database/022_bill_preparation_date.sql
psql "$DATABASE_URL" -f database/023_drop_refloat_post_tcec_fields.sql
psql "$DATABASE_URL" -f database/024_mmg_summary_settings.sql
psql "$DATABASE_URL" -f database/025_file_ir_flag.sql
psql "$DATABASE_URL" -f database/026_supply_order_firm_type.sql
psql "$DATABASE_URL" -f database/027_supply_order_stage_delivery.sql
psql "$DATABASE_URL" -f database/028_supply_order_milestones.sql
psql "$DATABASE_URL" -f database/029_file_markers.sql
psql "$DATABASE_URL" -f database/030_firm_type_settings.sql
psql "$DATABASE_URL" -f database/031_mode_settings.sql
psql "$DATABASE_URL" -f database/032_default_firm_types.sql
psql "$DATABASE_URL" -f database/033_file_type_settings.sql
psql "$DATABASE_URL" -f database/034_user_file_category_access.sql
psql "$DATABASE_URL" -f database/035_remove_cars_from_modes.sql
psql "$DATABASE_URL" -f database/036_add_cars_file_type.sql
psql "$DATABASE_URL" -f database/037_add_om_file_type.sql
psql "$DATABASE_URL" -f database/038_demand_cancelled_date.sql
psql "$DATABASE_URL" -f database/039_global_value_threshold_levels.sql
psql "$DATABASE_URL" -f database/040_canonical_global_value_threshold_levels.sql
psql "$DATABASE_URL" -f database/076_gem_bidding_modes.sql
psql "$DATABASE_URL" -f database/077_user_chart_bar_color.sql
psql "$DATABASE_URL" -f database/078_user_chart_color_order.sql
psql "$DATABASE_URL" -f database/079_global_chart_color_policy.sql
psql "$DATABASE_URL" -f database/080_payment_timing_include.sql
psql "$DATABASE_URL" -f database/081_actual_job_completion_date.sql
psql "$DATABASE_URL" -f database/082_job_completion_received_date.sql
psql "$DATABASE_URL" -f database/083_supply_order_runtime_schema.sql
psql "$DATABASE_URL" -f database/084_shared_quick_access.sql
psql "$DATABASE_URL" -f database/085_shared_quick_entry_excel_presets.sql
psql "$DATABASE_URL" -f database/086_delay_status_default_days.sql
psql "$DATABASE_URL" -f database/087_refloat_gem_undertaking_date.sql
psql "$DATABASE_URL" -f database/088_refloat_recommendation_date.sql
psql "$DATABASE_URL" -f database/089_refloat_bidding_stage_over.sql
psql "$DATABASE_URL" -f database/090_financial_year_archive.sql
psql "$DATABASE_URL" -f database/091_file_message_recipients.sql
psql "$DATABASE_URL" -f database/092_backup_schedule.sql
psql "$DATABASE_URL" -f database/093_backup_run_log.sql
psql "$DATABASE_URL" -f database/094_protected_backup_restore_authorization.sql
psql "$DATABASE_URL" -f database/095_protected_backup_recovery_password.sql
psql "$DATABASE_URL" -f database/096_refloat_bidding_fields.sql
psql "$DATABASE_URL" -f database/097_master_firm_name_required.sql
psql "$DATABASE_URL" -f database/098_permanent_message_deletion_and_nested_row_ids.sql
psql "$DATABASE_URL" -f database/099_table_field_preset_configuration.sql
psql "$DATABASE_URL" -f database/100_user_ui_font_scale.sql
```

The backend will read the same `DATABASE_URL` from `backend/.env`.

The auth migration creates the initial admin login:

- Username: `ovais`
- Password: `ovais123`

```sh
cd backend
cp .env.example .env
npm install
npm run dev
```

Once the server is running, the database connection health check is:

```sh
curl http://localhost:3000/api/health
```

## Initial API Routes

- `GET /api/health`
- `POST /api/auth/login`
- `POST /api/auth/viewer-login`
- `GET /api/auth/me`
- `POST /api/auth/logout`
- `GET /api/divisions`
- `POST /api/divisions`
- `PATCH /api/divisions/:id`
- `DELETE /api/divisions/:id`
- `GET /api/users`
- `POST /api/users`
- `PATCH /api/users/:id`
- `DELETE /api/users/:id`
- `GET /api/settings`
- `PATCH /api/settings`
- `GET /api/files`
- `GET /api/files/:id`
- `POST /api/files`
- `PATCH /api/files/:id`
- `DELETE /api/files/:id`
- `GET /api/messages`
- `POST /api/messages`
- `POST /api/messages/:id/replies`
- `POST /api/messages/:id/resolve`

The file endpoints accept and return the current frontend-style camelCase shape. Empty strings are stored as `null` for dates, numbers, and optional text fields. Nested file data is stored in child tables:

- `invitedFirms` and `bidderFirms` -> `file_firms`
- `supplyOrders` -> `supply_orders`
- `remarks` -> `file_remarks`
- `markers` -> `file_markers`
- `messages` -> `file_messages` and `file_message_replies`
- `completedMilestones` -> `file_completed_milestones`

## Main Tables

- `files`: core file/procurement records.
- `divisions`: office divisions such as Mechanical, Electrical, Electronics.
- `division_year_allocations`: year-wise active flag and capital/revenue allocation per division.
- `division_merges`: year-wise division merge decisions.
- `division_merge_sources`: source divisions included in each merge.
- `file_division_history`: audit trail when files move between divisions.
- `indentors`: division-wise indentor master list used when adding or editing files.
- `tcec_committees`: year-wise TCEC committee names.
- `file_year_activity`: financial years where a file is active or continued.
- `user_table_field_presets`: private table field presets for each editor, sub-admin, or viewer.
- `value_threshold_levels`: shared admin-defined file value thresholds (`financial_year = '__global__'`).
- `app_users`: temporary app users and future login users.
- `user_divisions`: division access for non-admin users.
- `app_settings`: workspace settings used by the frontend and backend.
- `backup_schedule_settings`: administrator-controlled server-side full recovery backup schedule and run status.
- `backup_run_log`: persistent success/failure history for local, full-recovery, and scheduled backups.
- `protected_backup_settings`: hashed Upload password and six-digit recovery password for protected backup restores.
- `financial_years`: saved financial years shown in year dropdowns.
- `file_firms`: invited and bidder firm rows.
- `supply_orders`: multiple supply order rows for a file.
- `file_remarks`: remarks grouped by section.
- `file_markers`: file-specific searchable keyword markers.
- `file_messages`: division viewer queries grouped by file and section.
- `file_message_replies`: editor/admin replies to file messages.
- `divisions.messages_enabled`: admin-controlled switch for enabling viewer messages per division.
- `app_settings.mmg_live_enabled` / `mmg_live_options`: admin-selected trial MMG Live public dashboard blocks.
- `file_completed_milestones`: completed milestone names per file.

The schema is designed so the current frontend can later receive data in the same shape as `FileRecord`, while the backend stores repeated data like firms, remarks, and supply orders in proper child tables.

## Isolated performance QA database

Large performance cohorts must not be seeded into the application database. Create a separate PostgreSQL database whose name starts with `recordkeeper_qa_perf`, then initialize it with the same migrations:

```sh
export QA_DATABASE_URL=postgresql://myishasiddiqui@localhost:5432/recordkeeper_qa_perf
npm run qa:perf:db
QA_DATABASE_URL="$QA_DATABASE_URL" npm run qa:perf:seed
```

Run the backend against that database on a separate port and benchmark it with `scripts/benchmark-performance.mjs`. The benchmark script archives years in the QA database and reports timings for the 10,000-, 8,000-, 6,000-, 4,000-, and 2,000-file searchable cohorts. Clean the cohort only in the QA database:

```sh
QA_DATABASE_URL="$QA_DATABASE_URL" npm run qa:perf:cleanup
```

To remove the isolated database completely after the benchmark, use the guarded drop action (it only accepts names beginning with `recordkeeper_qa_perf`):

```sh
QA_DATABASE_URL="$QA_DATABASE_URL" QA_PERF_DB_ACTION=drop npm run qa:perf:db
```

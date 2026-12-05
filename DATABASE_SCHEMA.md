# Esquema do banco local (Drift / SQLite3MultipleCiphers)
schemaVersion 1. Datas em UTC (epoch). Banco inteiro criptografado (`PRAGMA hexkey`).
Índices e `PRAGMA foreign_keys = ON` em `app_database.dart`. Gerado a partir de `lib/core/database/tables.dart`.

## `patient_profiles`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| display_name | text |  |
| age_range | text | child / teen / adult |
| treatment_start | datetime | nulo |
| orthodontist_name | text | nulo |
| clinic_name | text | nulo |
| wake_minutes | int | padrão 420 |
| sleep_minutes | int | padrão 1380 |
| avatar_icon | text | padrão 'smile' |
| avatar_color | int | padrão 0xFF289775 |
| photo_path | text | nulo |
| guardian_consent | bool | padrão false |
| created_at | datetime |  |
| updated_at | datetime |  |

## `treatment_devices`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| type | text | DeviceType.name |
| label | text | nulo |
| start_date | datetime | nulo |
| active | bool | padrão true |
| created_at | datetime |  |

## `prescriptions`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| series_id | text |  |
| version | int | padrão 1 |
| kind | text | WearKind.name |
| hours_per_day | real | nulo |
| change_every_hours | real | nulo |
| wear_period | text | nulo; day / night / full |
| schedule_note | text | nulo |
| start_date | datetime | nulo |
| review_date | datetime | nulo |
| notes | text | nulo |
| source | text | patient_entered / professional_in_person / professional_remote |
| author_name | text | nulo |
| created_at | datetime |  |
| superseded_at | datetime | nulo |

## `wear_sessions`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| kind | text |  |
| start_at | datetime |  |
| end_at | datetime | nulo |
| note | text | nulo |
| origin | text | padrão 'timer'; timer / manual / correction |
| created_at | datetime |  |
| edited_at | datetime | nulo |
| deleted_at | datetime | nulo |

## `elastic_replacements`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| at | datetime |  |
| note | text | nulo |

## `device_incidents`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| device_kind | text |  |
| kind | text | forgot / lost / broken / problem |
| at | datetime |  |
| note | text | nulo |

## `hygiene_logs`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| type | text | RoutineKind.name (higiene) |
| at | datetime |  |
| duration_seconds | int | nulo |
| routine_item_id | text | nulo |
| method | text | padrão 'manual'; timer / manual |
| deleted_at | datetime | nulo |

## `routine_items`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| kind | text |  |
| title | text |  |
| minutes_of_day | int | nulo |
| days_mask | int | padrão 0x7F |
| enabled | bool | padrão true |
| remind | bool | padrão true |
| origin | text | padrão 'personal' |
| sort_order | int | padrão 0 |
| created_at | datetime |  |

## `task_completions`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| task_key | text |  |
| day_key | text |  |
| status | text | done / justified |
| justification | text | nulo |
| completed_at | datetime |  |

Restrição única: `{taskKey, dayKey},`

## `aligner_cycles`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| number | int |  |
| total | int | nulo |
| start_date | datetime |  |
| planned_change_date | datetime | nulo |
| confirmed_change_at | datetime | nulo |
| note | text | nulo |

## `instructions`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| series_id | text |  |
| version | int | padrão 1 |
| title | text |  |
| body | text |  |
| category | text |  |
| priority | int | padrão 1; 0 baixa, 1 normal, 2 alta |
| start_date | datetime | nulo |
| end_date | datetime | nulo |
| frequency | text | nulo |
| status | text | padrão 'new'; new / viewed / following / closed |
| author_name | text | nulo |
| source | text | patient_entered / professional_in_person / professional_remote |
| appointment_id | text | nulo |
| created_at | datetime |  |
| read_at | datetime | nulo |
| superseded_at | datetime | nulo |

## `instruction_attachments`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| instruction_id | text | FK |
| file_path | text | arquivo criptografado |
| mime_type | text |  |
| created_at | datetime |  |

## `instruction_templates`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| title | text |  |
| body | text |  |
| category | text |  |
| created_at | datetime |  |

## `appointments`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| type | text | maintenance / return / evaluation / installation / removal / other |
| start_at | datetime |  |
| duration_minutes | int | padrão 30 |
| professional | text | nulo |
| clinic | text | nulo |
| address | text | nulo |
| notes | text | nulo |
| status | text | padrão 'scheduled'; scheduled / attended / missed / cancelled |
| confirmed_by_clinic | bool | padrão false |
| reminder_offsets | text | padrão '1440,120'; minutos, CSV |
| created_at | datetime |  |
| updated_at | datetime |  |

## `appointment_history`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| appointment_id | text | FK |
| change | text |  |
| previous_start_at | datetime | nulo |
| at | datetime |  |

## `discomfort_logs`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| at | datetime |  |
| intensity | int |  |
| regions | text | padrão ''; CSV |
| symptoms | text | padrão ''; CSV |
| notes | text | nulo |
| created_at | datetime |  |

## `discomfort_attachments`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| log_id | text | FK |
| file_path | text |  |
| created_at | datetime |  |

## `progress_photos`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| taken_at | datetime |  |
| angle | text | front / right / left / smile / other |
| file_path | text | arquivo criptografado (AES-GCM) |
| stage_id | text | nulo |
| note | text | nulo |
| created_at | datetime |  |

## `treatment_stages`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| name | text |  |
| sort_order | int |  |
| started_at | datetime | nulo |
| completed_at | datetime | nulo |
| notes | text | nulo |
| is_milestone | bool | padrão false |
| estimate | text | nulo; estimativa informada pelo profissional |
| source | text | padrão 'template' |

## `xp_transactions`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| idempotency_key | text | único |
| amount | int |  |
| reason | text |  |
| at | datetime |  |

## `user_achievements`

| coluna | tipo | detalhes |
|---|---|---|
| achievement_id | text |  |
| unlocked_at | datetime |  |
| seen | bool | padrão false |

## `streak_pauses`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| start_day | text |  |
| end_day | text | nulo |
| reason | text |  |
| created_at | datetime |  |

## `user_inventory`

| coluna | tipo | detalhes |
|---|---|---|
| item_id | text |  |
| unlocked_at | datetime |  |

## `app_settings`

| coluna | tipo | detalhes |
|---|---|---|
| key | text |  |
| value | text |  |

## `notification_history`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| notification_id | int |  |
| kind | text |  |
| title | text |  |
| scheduled_for | datetime | nulo |
| event | text | scheduled / shown / action / snoozed |
| created_at | datetime |  |

## `consent_records`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| consent_type | text |  |
| document_version | text |  |
| granted | bool |  |
| at | datetime |  |

## `audit_logs`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| at | datetime |  |
| action | text |  |
| entity | text |  |
| entity_id | text | nulo |
| detail | text | nulo; nunca dados clínicos |

## `sync_queue`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| entity | text |  |
| entity_id | text |  |
| operation | text | upsert / delete |
| payload | text |  |
| attempts | int | padrão 0 |
| next_attempt_at | datetime |  |
| last_error | text | nulo |
| created_at | datetime |  |

## `reports`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| created_at | datetime |  |
| period_start | datetime |  |
| period_end | datetime |  |
| sections | text |  |
| file_path | text | nulo |

## `report_shares`

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| report_id | text | FK |
| channel | text | native_share / email / whatsapp / internal |
| at | datetime |  |

## `security_preferences` (v2)

Sem PIN, senha, código de recuperação ou dados biométricos (verificadores ficam no cofre do sistema).

| coluna | tipo | detalhes |
|---|---|---|
| user_id | text | PK (`local` no modo offline) |
| app_lock_enabled | bool | padrão false |
| authentication_method | text | biometric / pin / password / device / none |
| biometric_enabled | bool | padrão false |
| fallback_method | text | nulo · pin / password / device |
| auto_lock_seconds | int | padrão 0 (imediato) |
| protect_recent_apps | bool | padrão true |
| protect_sensitive_screens | bool | padrão true |
| hide_notification_content | bool | padrão true |
| allow_device_recovery | bool | padrão false |
| created_at | datetime |  |
| updated_at | datetime |  |

## `security_events` (v2)

Retenção: 90 dias e no máximo 500 linhas.

| coluna | tipo | detalhes |
|---|---|---|
| id | text | PK (UUID v4) |
| user_id | text |  |
| event_type | text | lockEnabled / lockDisabled / methodChanged / authSuccess / authFailure / temporaryLockout / recovery / biometricInvalidated |
| authentication_method | text | nulo · biometric / pin / password / device / recoveryCode |
| success | bool |  |
| created_at | datetime | índice |

## Migrações
- v1 → v2: cria `security_preferences` e `security_events`; nenhuma tabela existente é
  alterada. As preferências antigas `security.*` são convertidas na primeira leitura.

## Backend opcional
Ver `supabase/migrations/20261204000000_init.sql`: `profiles`, `professional_verifications`, `care_links` (escopos), `remote_prescriptions`, `remote_instructions`, `shared_reports`, `messages`, `access_audit`, todas com RLS.

## v3 — Adesão e Elásticos (migração não destrutiva e idempotente)
- `prescriptions` + `elastic_type`, `elastic_class`, `elastic_size`, `elastic_force`, `positioning`,
  `change_protocol` (interval|times|moments|free), `change_slots` ("rótulo@minutos;…"),
  `changes_per_day`, `status` (active|paused|suspended|completed, padrão active), `end_date`.
- `elastic_replacements` + `origin` (button|notification|routine|manual), `xp_key`,
  `prescription_id`, `deleted_at` (exclusão lógica).
- `notification_history` + `body`, `route`, `read_at` (event = 'inbox' para a central do app).
- `daily_adherence_records` (day_key, category, goal_state, goal_value, registered_value,
  percent, goal_version_id, has_records, finalized) — único (day_key, category).
- `challenge_progress` (challenge_id, period_key, start/end_day, days_met, days_required,
  status, completed_at) — único (challenge_id, period_key).
- Equivalências do pedido: elastic_prescriptions/adherence_goal_versions/treatment_device_status
  → `prescriptions` versionada; elastic_wear_sessions → `wear_sessions`; elastic_reminder_schedules
  → protocolo da prescrição + planejador; weekly_challenges → `challenge_progress`;
  achievement_unlocks → `user_achievements`; xp_transactions (existente).

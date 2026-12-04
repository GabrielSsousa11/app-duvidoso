-- ORTHO LIFE — esquema remoto opcional (Supabase/PostgreSQL).
-- Princípios: o app usa apenas a chave pública "anon" + sessão do usuário;
-- TODA autorização é imposta aqui via Row Level Security. Nenhuma chave
-- service_role deve existir no aplicativo.

create extension if not exists pgcrypto;

-- Perfis vinculados a auth.users ------------------------------------------
create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  role text not null check (role in ('patient', 'professional', 'guardian')),
  display_name text not null check (char_length(display_name) between 1 and 60),
  created_at timestamptz not null default now()
);

-- Profissionais precisam de verificação manual (CRO) antes de qualquer acesso.
create table public.professional_verifications (
  professional_id uuid primary key references public.profiles(id) on delete cascade,
  cro_number text not null,
  cro_state char(2) not null,
  verified_at timestamptz,
  verified_by text
);

-- Vínculo paciente ↔ profissional/responsável, criado pelo paciente por código.
create table public.care_links (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references public.profiles(id) on delete cascade,
  member_id uuid references public.profiles(id) on delete cascade,
  kind text not null check (kind in ('professional', 'guardian')),
  invite_code_hash text not null,
  invite_expires_at timestamptz not null,
  scopes text[] not null default '{}'::text[]
    check (scopes <@ array['read_adherence','read_reports','write_prescriptions','write_instructions','messages']::text[]),
  status text not null default 'pending' check (status in ('pending', 'active', 'revoked')),
  consent_version text not null,
  created_at timestamptz not null default now(),
  revoked_at timestamptz
);
create index on public.care_links (patient_id);
create index on public.care_links (member_id) where status = 'active';

create or replace function public.has_scope(p_patient uuid, p_scope text)
returns boolean language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from care_links l
    left join professional_verifications v on v.professional_id = l.member_id
    where l.patient_id = p_patient
      and l.member_id = auth.uid()
      and l.status = 'active'
      and p_scope = any (l.scopes)
      and (l.kind = 'guardian' or v.verified_at is not null)
  );
$$;

-- Dados clínicos compartilhados (apenas o que o paciente autorizou) ---------
create table public.remote_prescriptions (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references public.profiles(id) on delete cascade,
  author_id uuid not null references public.profiles(id),
  series_id uuid not null,
  version int not null check (version > 0),
  kind text not null check (kind in ('elastic', 'aligner', 'retainer', 'removable')),
  daily_target_minutes int check (daily_target_minutes between 0 and 1440),
  details jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  unique (series_id, version)
);

create table public.remote_instructions (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references public.profiles(id) on delete cascade,
  author_id uuid not null references public.profiles(id),
  title text not null check (char_length(title) between 1 and 120),
  body text not null check (char_length(body) <= 5000),
  category text not null,
  created_at timestamptz not null default now(),
  read_at timestamptz
);

create table public.shared_reports (
  id uuid primary key default gen_random_uuid(),
  patient_id uuid not null references public.profiles(id) on delete cascade,
  recipient_id uuid not null references public.profiles(id) on delete cascade,
  summary jsonb not null,
  expires_at timestamptz not null,
  created_at timestamptz not null default now()
);

create table public.messages (
  id uuid primary key default gen_random_uuid(),
  link_id uuid not null references public.care_links(id) on delete cascade,
  sender_id uuid not null references public.profiles(id),
  body text not null check (char_length(body) between 1 and 2000),
  created_at timestamptz not null default now()
);

create table public.access_audit (
  id bigint generated always as identity primary key,
  actor_id uuid not null,
  patient_id uuid not null,
  action text not null,
  at timestamptz not null default now()
);

-- RLS ----------------------------------------------------------------------
alter table public.profiles enable row level security;
alter table public.professional_verifications enable row level security;
alter table public.care_links enable row level security;
alter table public.remote_prescriptions enable row level security;
alter table public.remote_instructions enable row level security;
alter table public.shared_reports enable row level security;
alter table public.messages enable row level security;
alter table public.access_audit enable row level security;

create policy profiles_self on public.profiles
  for all using (id = auth.uid()) with check (id = auth.uid());
create policy profiles_linked_read on public.profiles for select using (
  exists (select 1 from care_links l where l.status = 'active'
          and ((l.patient_id = auth.uid() and l.member_id = profiles.id)
            or (l.member_id = auth.uid() and l.patient_id = profiles.id))));

-- Verificação: o profissional lê a própria; escrita só pelo painel administrativo (service_role, fora do app).
create policy verif_self_read on public.professional_verifications for select using (professional_id = auth.uid());
create policy verif_self_insert on public.professional_verifications for insert
  with check (professional_id = auth.uid() and verified_at is null and verified_by is null);

-- Vínculos: o paciente cria, gerencia e revoga; o membro vê os seus.
create policy links_patient on public.care_links
  for all using (patient_id = auth.uid()) with check (patient_id = auth.uid());
create policy links_member_read on public.care_links for select using (member_id = auth.uid());

create policy rx_patient_read on public.remote_prescriptions for select using (patient_id = auth.uid());
create policy rx_member_read on public.remote_prescriptions for select using (has_scope(patient_id, 'read_adherence'));
create policy rx_member_write on public.remote_prescriptions for insert
  with check (author_id = auth.uid() and has_scope(patient_id, 'write_prescriptions'));

create policy ins_patient_read on public.remote_instructions for select using (patient_id = auth.uid());
create policy ins_patient_mark_read on public.remote_instructions for update
  using (patient_id = auth.uid()) with check (patient_id = auth.uid());
create policy ins_member_write on public.remote_instructions for insert
  with check (author_id = auth.uid() and has_scope(patient_id, 'write_instructions'));
create policy ins_member_read on public.remote_instructions for select
  using (author_id = auth.uid() and has_scope(patient_id, 'write_instructions'));

create policy reports_patient on public.shared_reports
  for all using (patient_id = auth.uid()) with check (patient_id = auth.uid());
create policy reports_recipient on public.shared_reports for select
  using (recipient_id = auth.uid() and expires_at > now() and has_scope(patient_id, 'read_reports'));

create policy messages_rw on public.messages for all using (
  exists (select 1 from care_links l where l.id = messages.link_id and l.status = 'active'
          and (l.patient_id = auth.uid() or (l.member_id = auth.uid() and 'messages' = any (l.scopes)))))
  with check (sender_id = auth.uid() and exists (
    select 1 from care_links l where l.id = messages.link_id and l.status = 'active'
      and (l.patient_id = auth.uid() or (l.member_id = auth.uid() and 'messages' = any (l.scopes)))));

create policy audit_patient_read on public.access_audit for select using (patient_id = auth.uid());

-- Aceite de convite: só via função (o membro não pode editar o vínculo diretamente).
create or replace function public.accept_invite(p_code text)
returns uuid language plpgsql security definer set search_path = public as $$
declare v_id uuid;
begin
  update care_links set member_id = auth.uid(), status = 'active'
   where invite_code_hash = encode(digest(p_code, 'sha256'), 'hex')
     and status = 'pending' and invite_expires_at > now() and member_id is null
     and patient_id <> auth.uid()
  returning id into v_id;
  if v_id is null then raise exception 'convite inválido ou expirado'; end if;
  insert into access_audit (actor_id, patient_id, action)
    select auth.uid(), patient_id, 'invite.accepted' from care_links where id = v_id;
  return v_id;
end $$;
revoke all on function public.accept_invite(text) from public;
grant execute on function public.accept_invite(text) to authenticated;
revoke all on function public.has_scope(uuid, text) from public;
grant execute on function public.has_scope(uuid, text) to authenticated;

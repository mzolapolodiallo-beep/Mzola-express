create extension if not exists pgcrypto;

create type public.user_role as enum ('chargeur', 'transporteur', 'administrateur');
create type public.document_status as enum ('en_attente', 'verifie', 'rejete');
create type public.freight_mode as enum ('FTL', 'LTL');
create type public.mission_status as enum ('attribue', 'charge', 'transit', 'frontiere', 'livre');

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null default '',
  phone text,
  role public.user_role not null default 'chargeur',
  verified boolean not null default false,
  created_at timestamptz not null default now()
);
create table public.exchange_rates (
  id uuid primary key default gen_random_uuid(),
  xof_to_gnf numeric(12,4) not null check (xof_to_gnf > 0),
  updated_by uuid references public.profiles(id),
  updated_at timestamptz not null default now()
);
insert into public.exchange_rates (xof_to_gnf) values (14.2);

create table public.vehicles (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references public.profiles(id) on delete cascade,
  category text not null,
  registration text,
  capacity_tonnes numeric(10,2),
  modes public.freight_mode[] not null default '{FTL}',
  created_at timestamptz not null default now()
);
create table public.kyc_documents (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references public.profiles(id) on delete cascade,
  vehicle_id uuid references public.vehicles(id) on delete cascade,
  document_type text not null check (document_type in ('carte_grise','assurance_carte_brune','permis')),
  storage_path text not null,
  status public.document_status not null default 'en_attente',
  reviewed_by uuid references public.profiles(id),
  reviewed_at timestamptz,
  created_at timestamptz not null default now()
);
create table public.freight_offers (
  id uuid primary key default gen_random_uuid(),
  shipper_id uuid not null references public.profiles(id),
  origin text not null,
  destination text not null,
  route text not null,
  cargo_description text not null,
  cargo_category text not null,
  weight_kg numeric(12,2) not null check (weight_kg > 0),
  volume_m3 numeric(12,2),
  packaging text,
  vehicle_category text not null,
  mode public.freight_mode not null,
  customs_status text not null,
  proposed_amount numeric(14,2) not null check (proposed_amount > 0),
  currency text not null check (currency in ('XOF','GNF')),
  status text not null default 'active',
  created_at timestamptz not null default now()
);
create table public.freight_applications (
  id uuid primary key default gen_random_uuid(),
  offer_id uuid not null references public.freight_offers(id) on delete cascade,
  carrier_id uuid not null references public.profiles(id),
  counter_amount numeric(14,2),
  currency text not null check (currency in ('XOF','GNF')),
  status text not null default 'pending',
  created_at timestamptz not null default now(),
  unique (offer_id, carrier_id)
);
create table public.missions (
  id uuid primary key default gen_random_uuid(),
  offer_id uuid not null references public.freight_offers(id),
  carrier_id uuid not null references public.profiles(id),
  status public.mission_status not null default 'attribue',
  delivery_otp_hash text not null,
  delivered_at timestamptz,
  created_at timestamptz not null default now()
);
create table public.truck_availability (
  id uuid primary key default gen_random_uuid(),
  carrier_id uuid not null references public.profiles(id) on delete cascade,
  vehicle_id uuid references public.vehicles(id),
  city text not null,
  available_date date not null,
  capacity_tonnes numeric(10,2) not null,
  desired_destination text not null,
  status text not null default 'available',
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.exchange_rates enable row level security;
alter table public.vehicles enable row level security;
alter table public.kyc_documents enable row level security;
alter table public.freight_offers enable row level security;
alter table public.freight_applications enable row level security;
alter table public.missions enable row level security;
alter table public.truck_availability enable row level security;

create policy "Profiles are visible to authenticated users" on public.profiles for select to authenticated using (true);
create policy "Users create own profile" on public.profiles for insert to authenticated with check (id = auth.uid());
create policy "Users update own profile" on public.profiles for update to authenticated using (id = auth.uid()) with check (id = auth.uid());
create policy "Rates are readable" on public.exchange_rates for select to anon, authenticated using (true);
create policy "Vehicles are visible to authenticated users" on public.vehicles for select to authenticated using (true);
create policy "Owners manage vehicles" on public.vehicles for all to authenticated using (owner_id = auth.uid()) with check (owner_id = auth.uid());
create policy "KYC owners and admins read documents" on public.kyc_documents for select to authenticated using (owner_id = auth.uid() or exists (select 1 from public.profiles p where p.id = auth.uid() and p.role = 'administrateur'));
create policy "Owners upload KYC" on public.kyc_documents for insert to authenticated with check (owner_id = auth.uid());
create policy "Active freight is publicly readable" on public.freight_offers for select to anon, authenticated using (status = 'active' or shipper_id = auth.uid());
create policy "Shippers create offers" on public.freight_offers for insert to authenticated with check (shipper_id = auth.uid());
create policy "Shippers manage own offers" on public.freight_offers for update to authenticated using (shipper_id = auth.uid()) with check (shipper_id = auth.uid());
create policy "Applications visible to involved parties" on public.freight_applications for select to authenticated using (carrier_id = auth.uid() or exists (select 1 from public.freight_offers f where f.id = offer_id and f.shipper_id = auth.uid()));
create policy "Carriers apply to freight" on public.freight_applications for insert to authenticated with check (carrier_id = auth.uid());
create policy "Carrier owns availability" on public.truck_availability for all to authenticated using (carrier_id = auth.uid()) with check (carrier_id = auth.uid());
create policy "Availability is publicly readable" on public.truck_availability for select to anon, authenticated using (status = 'available');
create policy "Mission parties can read missions" on public.missions for select to authenticated using (carrier_id = auth.uid() or exists (select 1 from public.freight_offers f where f.id = offer_id and f.shipper_id = auth.uid()));

insert into storage.buckets (id, name, public) values ('kyc-documents', 'kyc-documents', false) on conflict (id) do nothing;
create policy "Users upload own KYC files" on storage.objects for insert to authenticated with check (bucket_id = 'kyc-documents' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "Owners read their KYC files" on storage.objects for select to authenticated using (bucket_id = 'kyc-documents' and (storage.foldername(name))[1] = auth.uid()::text);

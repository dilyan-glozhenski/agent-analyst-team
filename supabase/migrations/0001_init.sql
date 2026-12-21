create extension if not exists vector;

-- business data (synthetic)
create table orders (id bigint generated always as identity primary key, ordered_at timestamptz, customer_id bigint, device text, channel text, campaign_id bigint, revenue numeric, margin numeric);
create table sessions (id bigint generated always as identity primary key, started_at timestamptz, device text, channel text, campaign_id bigint, reached_checkout boolean, purchased boolean);
create table customers (id bigint generated always as identity primary key, segment text, region text, signed_up_at timestamptz);
create table campaigns (id bigint generated always as identity primary key, name text, channel text, audience text, daily_spend numeric);
create table campaign_changes (id bigint generated always as identity primary key, campaign_id bigint, changed_at timestamptz, field text, old_value text, new_value text);

-- agent system
create table investigations (id uuid primary key default gen_random_uuid(), title text, status text, trigger_metric text, created_at timestamptz default now());
create table findings (id uuid primary key default gen_random_uuid(), investigation_id uuid references investigations, agent text, summary text, confidence numeric, evidence jsonb, created_at timestamptz default now());
create table recommendations (id uuid primary key default gen_random_uuid(), investigation_id uuid references investigations, title text, rationale text, impact text, risk text, status text default 'pending');
create table action_items (id uuid primary key default gen_random_uuid(), recommendation_id uuid references recommendations, owner text, due_date date, status text default 'not_started', expected_impact text, actual_impact text);
create table memories (id uuid primary key default gen_random_uuid(), investigation_id uuid, kind text, content text, embedding vector(768), created_at timestamptz default now());

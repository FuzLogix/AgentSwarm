drop extension if exists "pg_net";


  create table "public"."ops_action_runs" (
    "id" uuid not null default extensions.uuid_generate_v4(),
    "action_type" text not null,
    "status" text not null default 'running'::text,
    "triggers_evaluated" integer default 0,
    "reactions_processed" integer default 0,
    "insights_promoted" integer default 0,
    "outcomes_learned" integer default 0,
    "stale_steps_recovered" integer default 0,
    "stale_roundtables_recovered" integer default 0,
    "duration_ms" integer,
    "error_message" text,
    "metadata" jsonb default '{}'::jsonb,
    "started_at" timestamp with time zone not null default now(),
    "completed_at" timestamp with time zone
      );


alter table "public"."ops_action_runs" enable row level security;


  create table "public"."ops_agent_events" (
    "id" uuid not null default extensions.uuid_generate_v4(),
    "agent_id" text not null,
    "kind" text not null,
    "title" text not null,
    "summary" text,
    "tags" text[] default ARRAY[]::text[],
    "metadata" jsonb default '{}'::jsonb,
    "created_at" timestamp with time zone not null default now()
      );


alter table "public"."ops_agent_events" enable row level security;


  create table "public"."ops_agent_memory" (
    "id" uuid not null default extensions.uuid_generate_v4(),
    "agent_id" text not null,
    "type" text not null,
    "content" text not null,
    "confidence" numeric(3,2) not null default 0.60,
    "tags" text[] default ARRAY[]::text[],
    "source_trace_id" text,
    "source_type" text,
    "superseded_by" uuid,
    "metadata" jsonb default '{}'::jsonb,
    "created_at" timestamp with time zone not null default now()
      );


alter table "public"."ops_agent_memory" enable row level security;


  create table "public"."ops_agent_reactions" (
    "id" uuid not null default extensions.uuid_generate_v4(),
    "source_agent_id" text not null,
    "source_event_id" uuid,
    "target_agent_id" text not null,
    "reaction_type" text not null,
    "tags" text[] default ARRAY[]::text[],
    "pattern_matched" jsonb,
    "status" text not null default 'pending'::text,
    "processed_at" timestamp with time zone,
    "created_at" timestamp with time zone not null default now()
      );


alter table "public"."ops_agent_reactions" enable row level security;


  create table "public"."ops_agent_relationships" (
    "id" uuid not null default extensions.uuid_generate_v4(),
    "agent_a" text not null,
    "agent_b" text not null,
    "affinity" numeric(3,2) not null default 0.50,
    "total_interactions" integer not null default 0,
    "positive_interactions" integer not null default 0,
    "negative_interactions" integer not null default 0,
    "last_interaction_at" timestamp with time zone,
    "drift_log" jsonb default '[]'::jsonb,
    "backstory" text,
    "created_at" timestamp with time zone not null default now(),
    "updated_at" timestamp with time zone not null default now()
      );


alter table "public"."ops_agent_relationships" enable row level security;


  create table "public"."ops_agent_souls" (
    "id" uuid not null default extensions.uuid_generate_v4(),
    "agent_id" text not null,
    "soul_content" text not null,
    "version" integer default 1,
    "created_at" timestamp with time zone default now(),
    "updated_at" timestamp with time zone default now()
      );


alter table "public"."ops_agent_souls" enable row level security;


  create table "public"."ops_conversation_schedule" (
    "id" uuid not null default extensions.uuid_generate_v4(),
    "hour_utc" integer not null,
    "name" text not null,
    "format" text not null,
    "required_participants" text[] default ARRAY[]::text[],
    "random_participant_count" integer default 0,
    "probability" numeric(3,2) not null default 1.0,
    "enabled" boolean not null default true,
    "metadata" jsonb default '{}'::jsonb,
    "created_at" timestamp with time zone not null default now()
      );


alter table "public"."ops_conversation_schedule" enable row level security;


  create table "public"."ops_initiative_queue" (
    "id" uuid not null default extensions.uuid_generate_v4(),
    "agent_id" text not null,
    "initiative_type" text not null,
    "status" text not null default 'pending'::text,
    "context" jsonb default '{}'::jsonb,
    "generated_proposal_id" uuid,
    "processed_at" timestamp with time zone,
    "error_message" text,
    "created_at" timestamp with time zone not null default now()
      );


alter table "public"."ops_initiative_queue" enable row level security;


  create table "public"."ops_mission_proposals" (
    "id" uuid not null default extensions.uuid_generate_v4(),
    "agent_id" text not null,
    "title" text not null,
    "status" text not null default 'pending'::text,
    "proposed_steps" jsonb not null default '[]'::jsonb,
    "created_at" timestamp with time zone not null default now(),
    "updated_at" timestamp with time zone not null default now()
      );


alter table "public"."ops_mission_proposals" enable row level security;


  create table "public"."ops_mission_steps" (
    "id" uuid not null default extensions.uuid_generate_v4(),
    "mission_id" uuid not null,
    "kind" text not null,
    "status" text not null default 'queued'::text,
    "step_data" jsonb default '{}'::jsonb,
    "result" jsonb,
    "error_message" text,
    "created_at" timestamp with time zone not null default now(),
    "updated_at" timestamp with time zone not null default now(),
    "started_at" timestamp with time zone,
    "completed_at" timestamp with time zone
      );


alter table "public"."ops_mission_steps" enable row level security;


  create table "public"."ops_missions" (
    "id" uuid not null default extensions.uuid_generate_v4(),
    "title" text not null,
    "status" text not null default 'approved'::text,
    "created_by" text not null,
    "created_at" timestamp with time zone not null default now(),
    "updated_at" timestamp with time zone not null default now(),
    "started_at" timestamp with time zone,
    "completed_at" timestamp with time zone
      );


alter table "public"."ops_missions" enable row level security;


  create table "public"."ops_policy" (
    "key" text not null,
    "value" jsonb not null default '{}'::jsonb,
    "description" text,
    "updated_at" timestamp with time zone not null default now(),
    "created_at" timestamp with time zone not null default now()
      );


alter table "public"."ops_policy" enable row level security;


  create table "public"."ops_quota_tracking" (
    "id" uuid not null default extensions.uuid_generate_v4(),
    "quota_type" text not null,
    "agent_id" text,
    "count" integer not null default 0,
    "quota_date" date not null default CURRENT_DATE,
    "metadata" jsonb default '{}'::jsonb,
    "created_at" timestamp with time zone not null default now(),
    "updated_at" timestamp with time zone not null default now()
      );


alter table "public"."ops_quota_tracking" enable row level security;


  create table "public"."ops_roundtable_queue" (
    "id" uuid not null default extensions.uuid_generate_v4(),
    "session_id" text not null,
    "format" text not null,
    "topic" text not null,
    "participants" text[] not null,
    "status" text not null default 'pending'::text,
    "scheduled_for" timestamp with time zone not null,
    "started_at" timestamp with time zone,
    "completed_at" timestamp with time zone,
    "turn_count" integer default 0,
    "max_turns" integer not null,
    "temperature" numeric(3,2) not null default 0.7,
    "conversation_data" jsonb default '[]'::jsonb,
    "error_message" text,
    "metadata" jsonb default '{}'::jsonb,
    "created_at" timestamp with time zone not null default now(),
    "updated_at" timestamp with time zone not null default now()
      );


alter table "public"."ops_roundtable_queue" enable row level security;


  create table "public"."ops_trigger_rules" (
    "id" uuid not null default extensions.uuid_generate_v4(),
    "name" text not null,
    "trigger_event" text not null,
    "conditions" jsonb default '{}'::jsonb,
    "action_config" jsonb default '{}'::jsonb,
    "cooldown_minutes" integer not null default 60,
    "enabled" boolean not null default true,
    "fire_count" integer not null default 0,
    "last_fired_at" timestamp with time zone,
    "created_at" timestamp with time zone not null default now(),
    "updated_at" timestamp with time zone not null default now()
      );


alter table "public"."ops_trigger_rules" enable row level security;


  create table "public"."ops_tweet_metrics" (
    "id" uuid not null default extensions.uuid_generate_v4(),
    "tweet_id" text not null,
    "agent_id" text not null,
    "content" text,
    "impressions" integer default 0,
    "likes" integer default 0,
    "retweets" integer default 0,
    "replies" integer default 0,
    "engagement_rate" numeric(5,4) default 0,
    "posted_at" timestamp with time zone not null,
    "last_updated_at" timestamp with time zone not null default now(),
    "metadata" jsonb default '{}'::jsonb,
    "created_at" timestamp with time zone not null default now()
      );


alter table "public"."ops_tweet_metrics" enable row level security;

CREATE INDEX idx_ops_action_runs_action_type ON public.ops_action_runs USING btree (action_type);

CREATE INDEX idx_ops_action_runs_started_at ON public.ops_action_runs USING btree (started_at DESC);

CREATE INDEX idx_ops_action_runs_status ON public.ops_action_runs USING btree (status);

CREATE INDEX idx_ops_agent_events_agent_id ON public.ops_agent_events USING btree (agent_id);

CREATE INDEX idx_ops_agent_events_created_at ON public.ops_agent_events USING btree (created_at DESC);

CREATE INDEX idx_ops_agent_events_kind ON public.ops_agent_events USING btree (kind);

CREATE INDEX idx_ops_agent_events_tags ON public.ops_agent_events USING gin (tags);

CREATE INDEX idx_ops_agent_memory_active ON public.ops_agent_memory USING btree (agent_id, type) WHERE (superseded_by IS NULL);

CREATE INDEX idx_ops_agent_memory_agent_id ON public.ops_agent_memory USING btree (agent_id);

CREATE INDEX idx_ops_agent_memory_confidence ON public.ops_agent_memory USING btree (confidence DESC);

CREATE INDEX idx_ops_agent_memory_created_at ON public.ops_agent_memory USING btree (created_at DESC);

CREATE INDEX idx_ops_agent_memory_source_trace ON public.ops_agent_memory USING btree (source_trace_id) WHERE (source_trace_id IS NOT NULL);

CREATE INDEX idx_ops_agent_memory_tags ON public.ops_agent_memory USING gin (tags);

CREATE INDEX idx_ops_agent_memory_type ON public.ops_agent_memory USING btree (type);

CREATE INDEX idx_ops_agent_reactions_created_at ON public.ops_agent_reactions USING btree (created_at DESC);

CREATE INDEX idx_ops_agent_reactions_source_agent ON public.ops_agent_reactions USING btree (source_agent_id);

CREATE INDEX idx_ops_agent_reactions_status ON public.ops_agent_reactions USING btree (status) WHERE (status = 'pending'::text);

CREATE INDEX idx_ops_agent_reactions_tags ON public.ops_agent_reactions USING gin (tags);

CREATE INDEX idx_ops_agent_reactions_target_agent ON public.ops_agent_reactions USING btree (target_agent_id);

CREATE INDEX idx_ops_agent_relationships_affinity ON public.ops_agent_relationships USING btree (affinity);

CREATE INDEX idx_ops_agent_relationships_agents ON public.ops_agent_relationships USING btree (agent_a, agent_b);

CREATE INDEX idx_ops_agent_relationships_last_interaction ON public.ops_agent_relationships USING btree (last_interaction_at DESC);

CREATE INDEX idx_ops_conversation_schedule_enabled ON public.ops_conversation_schedule USING btree (enabled) WHERE (enabled = true);

CREATE INDEX idx_ops_conversation_schedule_hour ON public.ops_conversation_schedule USING btree (hour_utc);

CREATE INDEX idx_ops_initiative_queue_agent_id ON public.ops_initiative_queue USING btree (agent_id);

CREATE INDEX idx_ops_initiative_queue_created_at ON public.ops_initiative_queue USING btree (created_at DESC);

CREATE INDEX idx_ops_initiative_queue_status ON public.ops_initiative_queue USING btree (status) WHERE (status = 'pending'::text);

CREATE INDEX idx_ops_mission_proposals_agent_id ON public.ops_mission_proposals USING btree (agent_id);

CREATE INDEX idx_ops_mission_proposals_created_at ON public.ops_mission_proposals USING btree (created_at DESC);

CREATE INDEX idx_ops_mission_proposals_status ON public.ops_mission_proposals USING btree (status);

CREATE INDEX idx_ops_mission_steps_created_at ON public.ops_mission_steps USING btree (created_at DESC);

CREATE INDEX idx_ops_mission_steps_kind ON public.ops_mission_steps USING btree (kind);

CREATE INDEX idx_ops_mission_steps_mission_id ON public.ops_mission_steps USING btree (mission_id);

CREATE INDEX idx_ops_mission_steps_status ON public.ops_mission_steps USING btree (status);

CREATE INDEX idx_ops_missions_created_at ON public.ops_missions USING btree (created_at DESC);

CREATE INDEX idx_ops_missions_created_by ON public.ops_missions USING btree (created_by);

CREATE INDEX idx_ops_missions_status ON public.ops_missions USING btree (status);

CREATE INDEX idx_ops_policy_updated_at ON public.ops_policy USING btree (updated_at DESC);

CREATE INDEX idx_ops_quota_tracking_quota_date ON public.ops_quota_tracking USING btree (quota_date DESC);

CREATE INDEX idx_ops_quota_tracking_quota_type_agent ON public.ops_quota_tracking USING btree (quota_type, agent_id, quota_date);

CREATE INDEX idx_ops_roundtable_queue_created_at ON public.ops_roundtable_queue USING btree (created_at DESC);

CREATE INDEX idx_ops_roundtable_queue_format ON public.ops_roundtable_queue USING btree (format);

CREATE INDEX idx_ops_roundtable_queue_scheduled_for ON public.ops_roundtable_queue USING btree (scheduled_for);

CREATE INDEX idx_ops_roundtable_queue_status ON public.ops_roundtable_queue USING btree (status) WHERE (status = 'pending'::text);

CREATE INDEX idx_ops_trigger_rules_enabled ON public.ops_trigger_rules USING btree (enabled) WHERE (enabled = true);

CREATE INDEX idx_ops_trigger_rules_last_fired_at ON public.ops_trigger_rules USING btree (last_fired_at);

CREATE INDEX idx_ops_trigger_rules_trigger_event ON public.ops_trigger_rules USING btree (trigger_event);

CREATE INDEX idx_ops_tweet_metrics_agent_id ON public.ops_tweet_metrics USING btree (agent_id);

CREATE INDEX idx_ops_tweet_metrics_engagement_rate ON public.ops_tweet_metrics USING btree (engagement_rate DESC);

CREATE INDEX idx_ops_tweet_metrics_last_updated_at ON public.ops_tweet_metrics USING btree (last_updated_at DESC);

CREATE INDEX idx_ops_tweet_metrics_posted_at ON public.ops_tweet_metrics USING btree (posted_at DESC);

CREATE UNIQUE INDEX ops_action_runs_pkey ON public.ops_action_runs USING btree (id);

CREATE UNIQUE INDEX ops_agent_events_pkey ON public.ops_agent_events USING btree (id);

CREATE UNIQUE INDEX ops_agent_memory_pkey ON public.ops_agent_memory USING btree (id);

CREATE UNIQUE INDEX ops_agent_memory_source_trace_id_key ON public.ops_agent_memory USING btree (source_trace_id);

CREATE UNIQUE INDEX ops_agent_reactions_pkey ON public.ops_agent_reactions USING btree (id);

CREATE UNIQUE INDEX ops_agent_relationships_pkey ON public.ops_agent_relationships USING btree (id);

CREATE UNIQUE INDEX ops_agent_relationships_unique ON public.ops_agent_relationships USING btree (agent_a, agent_b);

CREATE UNIQUE INDEX ops_agent_souls_agent_id_key ON public.ops_agent_souls USING btree (agent_id);

CREATE UNIQUE INDEX ops_agent_souls_pkey ON public.ops_agent_souls USING btree (id);

CREATE UNIQUE INDEX ops_conversation_schedule_pkey ON public.ops_conversation_schedule USING btree (id);

CREATE UNIQUE INDEX ops_initiative_queue_pkey ON public.ops_initiative_queue USING btree (id);

CREATE UNIQUE INDEX ops_mission_proposals_pkey ON public.ops_mission_proposals USING btree (id);

CREATE UNIQUE INDEX ops_mission_steps_pkey ON public.ops_mission_steps USING btree (id);

CREATE UNIQUE INDEX ops_missions_pkey ON public.ops_missions USING btree (id);

CREATE UNIQUE INDEX ops_policy_pkey ON public.ops_policy USING btree (key);

CREATE UNIQUE INDEX ops_quota_tracking_pkey ON public.ops_quota_tracking USING btree (id);

CREATE UNIQUE INDEX ops_quota_tracking_unique ON public.ops_quota_tracking USING btree (quota_type, agent_id, quota_date);

CREATE UNIQUE INDEX ops_roundtable_queue_pkey ON public.ops_roundtable_queue USING btree (id);

CREATE UNIQUE INDEX ops_roundtable_queue_session_id_key ON public.ops_roundtable_queue USING btree (session_id);

CREATE UNIQUE INDEX ops_trigger_rules_name_key ON public.ops_trigger_rules USING btree (name);

CREATE UNIQUE INDEX ops_trigger_rules_pkey ON public.ops_trigger_rules USING btree (id);

CREATE UNIQUE INDEX ops_tweet_metrics_pkey ON public.ops_tweet_metrics USING btree (id);

CREATE UNIQUE INDEX ops_tweet_metrics_tweet_id_key ON public.ops_tweet_metrics USING btree (tweet_id);

alter table "public"."ops_action_runs" add constraint "ops_action_runs_pkey" PRIMARY KEY using index "ops_action_runs_pkey";

alter table "public"."ops_agent_events" add constraint "ops_agent_events_pkey" PRIMARY KEY using index "ops_agent_events_pkey";

alter table "public"."ops_agent_memory" add constraint "ops_agent_memory_pkey" PRIMARY KEY using index "ops_agent_memory_pkey";

alter table "public"."ops_agent_reactions" add constraint "ops_agent_reactions_pkey" PRIMARY KEY using index "ops_agent_reactions_pkey";

alter table "public"."ops_agent_relationships" add constraint "ops_agent_relationships_pkey" PRIMARY KEY using index "ops_agent_relationships_pkey";

alter table "public"."ops_agent_souls" add constraint "ops_agent_souls_pkey" PRIMARY KEY using index "ops_agent_souls_pkey";

alter table "public"."ops_conversation_schedule" add constraint "ops_conversation_schedule_pkey" PRIMARY KEY using index "ops_conversation_schedule_pkey";

alter table "public"."ops_initiative_queue" add constraint "ops_initiative_queue_pkey" PRIMARY KEY using index "ops_initiative_queue_pkey";

alter table "public"."ops_mission_proposals" add constraint "ops_mission_proposals_pkey" PRIMARY KEY using index "ops_mission_proposals_pkey";

alter table "public"."ops_mission_steps" add constraint "ops_mission_steps_pkey" PRIMARY KEY using index "ops_mission_steps_pkey";

alter table "public"."ops_missions" add constraint "ops_missions_pkey" PRIMARY KEY using index "ops_missions_pkey";

alter table "public"."ops_policy" add constraint "ops_policy_pkey" PRIMARY KEY using index "ops_policy_pkey";

alter table "public"."ops_quota_tracking" add constraint "ops_quota_tracking_pkey" PRIMARY KEY using index "ops_quota_tracking_pkey";

alter table "public"."ops_roundtable_queue" add constraint "ops_roundtable_queue_pkey" PRIMARY KEY using index "ops_roundtable_queue_pkey";

alter table "public"."ops_trigger_rules" add constraint "ops_trigger_rules_pkey" PRIMARY KEY using index "ops_trigger_rules_pkey";

alter table "public"."ops_tweet_metrics" add constraint "ops_tweet_metrics_pkey" PRIMARY KEY using index "ops_tweet_metrics_pkey";

alter table "public"."ops_action_runs" add constraint "ops_action_runs_action_type_check" CHECK ((action_type = ANY (ARRAY['heartbeat'::text, 'manual_trigger'::text, 'recovery'::text, 'maintenance'::text]))) not valid;

alter table "public"."ops_action_runs" validate constraint "ops_action_runs_action_type_check";

alter table "public"."ops_action_runs" add constraint "ops_action_runs_status_check" CHECK ((status = ANY (ARRAY['running'::text, 'completed'::text, 'failed'::text, 'partial'::text]))) not valid;

alter table "public"."ops_action_runs" validate constraint "ops_action_runs_status_check";

alter table "public"."ops_agent_events" add constraint "ops_agent_events_kind_check" CHECK ((kind = ANY (ARRAY['info'::text, 'warning'::text, 'error'::text, 'success'::text, 'action'::text, 'proposal'::text, 'completion'::text]))) not valid;

alter table "public"."ops_agent_events" validate constraint "ops_agent_events_kind_check";

alter table "public"."ops_agent_memory" add constraint "ops_agent_memory_confidence_check" CHECK (((confidence >= 0.00) AND (confidence <= 1.00))) not valid;

alter table "public"."ops_agent_memory" validate constraint "ops_agent_memory_confidence_check";

alter table "public"."ops_agent_memory" add constraint "ops_agent_memory_source_trace_id_key" UNIQUE using index "ops_agent_memory_source_trace_id_key";

alter table "public"."ops_agent_memory" add constraint "ops_agent_memory_source_type_check" CHECK ((source_type = ANY (ARRAY['conversation'::text, 'tweet_performance'::text, 'mission_outcome'::text, 'manual'::text, 'initiative'::text]))) not valid;

alter table "public"."ops_agent_memory" validate constraint "ops_agent_memory_source_type_check";

alter table "public"."ops_agent_memory" add constraint "ops_agent_memory_superseded_by_fkey" FOREIGN KEY (superseded_by) REFERENCES public.ops_agent_memory(id) ON DELETE SET NULL not valid;

alter table "public"."ops_agent_memory" validate constraint "ops_agent_memory_superseded_by_fkey";

alter table "public"."ops_agent_memory" add constraint "ops_agent_memory_type_check" CHECK ((type = ANY (ARRAY['insight'::text, 'pattern'::text, 'strategy'::text, 'preference'::text, 'lesson'::text]))) not valid;

alter table "public"."ops_agent_memory" validate constraint "ops_agent_memory_type_check";

alter table "public"."ops_agent_reactions" add constraint "ops_agent_reactions_reaction_type_check" CHECK ((reaction_type = ANY (ARRAY['diagnose'::text, 'analyze'::text, 'review'::text, 'respond'::text, 'collaborate'::text]))) not valid;

alter table "public"."ops_agent_reactions" validate constraint "ops_agent_reactions_reaction_type_check";

alter table "public"."ops_agent_reactions" add constraint "ops_agent_reactions_source_event_id_fkey" FOREIGN KEY (source_event_id) REFERENCES public.ops_agent_events(id) ON DELETE CASCADE not valid;

alter table "public"."ops_agent_reactions" validate constraint "ops_agent_reactions_source_event_id_fkey";

alter table "public"."ops_agent_reactions" add constraint "ops_agent_reactions_status_check" CHECK ((status = ANY (ARRAY['pending'::text, 'processed'::text, 'failed'::text, 'skipped'::text]))) not valid;

alter table "public"."ops_agent_reactions" validate constraint "ops_agent_reactions_status_check";

alter table "public"."ops_agent_relationships" add constraint "ops_agent_relationships_affinity_check" CHECK (((affinity >= 0.10) AND (affinity <= 0.95))) not valid;

alter table "public"."ops_agent_relationships" validate constraint "ops_agent_relationships_affinity_check";

alter table "public"."ops_agent_relationships" add constraint "ops_agent_relationships_alphabetical_check" CHECK ((agent_a < agent_b)) not valid;

alter table "public"."ops_agent_relationships" validate constraint "ops_agent_relationships_alphabetical_check";

alter table "public"."ops_agent_relationships" add constraint "ops_agent_relationships_unique" UNIQUE using index "ops_agent_relationships_unique";

alter table "public"."ops_agent_souls" add constraint "ops_agent_souls_agent_id_key" UNIQUE using index "ops_agent_souls_agent_id_key";

alter table "public"."ops_conversation_schedule" add constraint "ops_conversation_schedule_format_check" CHECK ((format = ANY (ARRAY['standup'::text, 'debate'::text, 'watercooler'::text, 'brainstorm'::text, 'war_room'::text, 'deep_dive'::text, 'check_in'::text, 'review'::text, 'strategy'::text, 'conflict_resolution'::text, 'mentoring'::text, 'retrospective'::text, 'planning'::text, 'celebration'::text, 'briefing'::text, 'night_shift'::text]))) not valid;

alter table "public"."ops_conversation_schedule" validate constraint "ops_conversation_schedule_format_check";

alter table "public"."ops_conversation_schedule" add constraint "ops_conversation_schedule_hour_check" CHECK (((hour_utc >= 0) AND (hour_utc <= 23))) not valid;

alter table "public"."ops_conversation_schedule" validate constraint "ops_conversation_schedule_hour_check";

alter table "public"."ops_conversation_schedule" add constraint "ops_conversation_schedule_probability_check" CHECK (((probability >= 0.0) AND (probability <= 1.0))) not valid;

alter table "public"."ops_conversation_schedule" validate constraint "ops_conversation_schedule_probability_check";

alter table "public"."ops_initiative_queue" add constraint "ops_initiative_queue_generated_proposal_id_fkey" FOREIGN KEY (generated_proposal_id) REFERENCES public.ops_mission_proposals(id) ON DELETE SET NULL not valid;

alter table "public"."ops_initiative_queue" validate constraint "ops_initiative_queue_generated_proposal_id_fkey";

alter table "public"."ops_initiative_queue" add constraint "ops_initiative_queue_initiative_type_check" CHECK ((initiative_type = ANY (ARRAY['self_directed'::text, 'conversation_action_item'::text, 'memory_triggered'::text, 'proactive'::text]))) not valid;

alter table "public"."ops_initiative_queue" validate constraint "ops_initiative_queue_initiative_type_check";

alter table "public"."ops_initiative_queue" add constraint "ops_initiative_queue_status_check" CHECK ((status = ANY (ARRAY['pending'::text, 'processing'::text, 'completed'::text, 'failed'::text, 'skipped'::text]))) not valid;

alter table "public"."ops_initiative_queue" validate constraint "ops_initiative_queue_status_check";

alter table "public"."ops_mission_proposals" add constraint "ops_mission_proposals_status_check" CHECK ((status = ANY (ARRAY['pending'::text, 'accepted'::text, 'rejected'::text]))) not valid;

alter table "public"."ops_mission_proposals" validate constraint "ops_mission_proposals_status_check";

alter table "public"."ops_mission_steps" add constraint "ops_mission_steps_kind_check" CHECK ((kind = ANY (ARRAY['draft_tweet'::text, 'crawl'::text, 'analyze'::text, 'research'::text, 'execute'::text, 'notify'::text]))) not valid;

alter table "public"."ops_mission_steps" validate constraint "ops_mission_steps_kind_check";

alter table "public"."ops_mission_steps" add constraint "ops_mission_steps_mission_id_fkey" FOREIGN KEY (mission_id) REFERENCES public.ops_missions(id) ON DELETE CASCADE not valid;

alter table "public"."ops_mission_steps" validate constraint "ops_mission_steps_mission_id_fkey";

alter table "public"."ops_mission_steps" add constraint "ops_mission_steps_status_check" CHECK ((status = ANY (ARRAY['queued'::text, 'running'::text, 'succeeded'::text, 'failed'::text]))) not valid;

alter table "public"."ops_mission_steps" validate constraint "ops_mission_steps_status_check";

alter table "public"."ops_missions" add constraint "ops_missions_status_check" CHECK ((status = ANY (ARRAY['approved'::text, 'running'::text, 'succeeded'::text, 'failed'::text]))) not valid;

alter table "public"."ops_missions" validate constraint "ops_missions_status_check";

alter table "public"."ops_quota_tracking" add constraint "ops_quota_tracking_quota_type_check" CHECK ((quota_type = ANY (ARRAY['tweet_posted'::text, 'content_drafted'::text, 'proposal_created'::text, 'mission_executed'::text]))) not valid;

alter table "public"."ops_quota_tracking" validate constraint "ops_quota_tracking_quota_type_check";

alter table "public"."ops_quota_tracking" add constraint "ops_quota_tracking_unique" UNIQUE using index "ops_quota_tracking_unique";

alter table "public"."ops_roundtable_queue" add constraint "ops_roundtable_queue_format_check" CHECK ((format = ANY (ARRAY['standup'::text, 'debate'::text, 'watercooler'::text, 'brainstorm'::text, 'war_room'::text, 'deep_dive'::text, 'check_in'::text, 'review'::text, 'strategy'::text, 'conflict_resolution'::text, 'mentoring'::text, 'retrospective'::text, 'planning'::text, 'celebration'::text, 'briefing'::text, 'night_shift'::text]))) not valid;

alter table "public"."ops_roundtable_queue" validate constraint "ops_roundtable_queue_format_check";

alter table "public"."ops_roundtable_queue" add constraint "ops_roundtable_queue_participants_check" CHECK (((array_length(participants, 1) >= 2) AND (array_length(participants, 1) <= 6))) not valid;

alter table "public"."ops_roundtable_queue" validate constraint "ops_roundtable_queue_participants_check";

alter table "public"."ops_roundtable_queue" add constraint "ops_roundtable_queue_session_id_key" UNIQUE using index "ops_roundtable_queue_session_id_key";

alter table "public"."ops_roundtable_queue" add constraint "ops_roundtable_queue_status_check" CHECK ((status = ANY (ARRAY['pending'::text, 'running'::text, 'succeeded'::text, 'failed'::text, 'cancelled'::text]))) not valid;

alter table "public"."ops_roundtable_queue" validate constraint "ops_roundtable_queue_status_check";

alter table "public"."ops_trigger_rules" add constraint "ops_trigger_rules_cooldown_check" CHECK ((cooldown_minutes >= 0)) not valid;

alter table "public"."ops_trigger_rules" validate constraint "ops_trigger_rules_cooldown_check";

alter table "public"."ops_trigger_rules" add constraint "ops_trigger_rules_name_key" UNIQUE using index "ops_trigger_rules_name_key";

alter table "public"."ops_trigger_rules" add constraint "ops_trigger_rules_trigger_event_check" CHECK ((trigger_event = ANY (ARRAY['tweet_high_engagement'::text, 'mission_failed'::text, 'content_published'::text, 'insight_promoted'::text, 'proactive_scan_signals'::text, 'proactive_draft_tweet'::text, 'proactive_research'::text, 'proactive_analyze_ops'::text]))) not valid;

alter table "public"."ops_trigger_rules" validate constraint "ops_trigger_rules_trigger_event_check";

alter table "public"."ops_tweet_metrics" add constraint "ops_tweet_metrics_tweet_id_key" UNIQUE using index "ops_tweet_metrics_tweet_id_key";

set check_function_bodies = off;

CREATE OR REPLACE FUNCTION public.apply_relationship_drift(p_agent_a text, p_agent_b text, p_drift numeric, p_reason text, p_conversation_id text DEFAULT NULL::text)
 RETURNS void
 LANGUAGE plpgsql
AS $function$
DECLARE
    v_a TEXT;
    v_b TEXT;
    v_current_affinity DECIMAL;
    v_new_affinity DECIMAL;
    v_clamped_drift DECIMAL;
    v_drift_log JSONB;
    v_drift_entry JSONB;
BEGIN
    -- Ensure alphabetical order
    IF p_agent_a < p_agent_b THEN
        v_a := p_agent_a;
        v_b := p_agent_b;
    ELSE
        v_a := p_agent_b;
        v_b := p_agent_a;
    END IF;
    
    -- Clamp drift to ±0.03
    v_clamped_drift := GREATEST(-0.03, LEAST(0.03, p_drift));
    
    -- Get current affinity and drift log
    SELECT affinity, drift_log INTO v_current_affinity, v_drift_log
    FROM ops_agent_relationships
    WHERE agent_a = v_a AND agent_b = v_b;
    
    IF NOT FOUND THEN
        RAISE EXCEPTION 'Relationship not found: % <-> %', v_a, v_b;
    END IF;
    
    -- Calculate new affinity (clamped to 0.10-0.95)
    v_new_affinity := GREATEST(0.10, LEAST(0.95, v_current_affinity + v_clamped_drift));
    
    -- Create drift log entry
    v_drift_entry := jsonb_build_object(
        'drift', v_clamped_drift,
        'reason', p_reason,
        'conversation_id', p_conversation_id,
        'at', NOW()
    );
    
    -- Keep last 20 entries
    v_drift_log := (
        SELECT jsonb_agg(elem ORDER BY (elem->>'at')::timestamptz DESC)
        FROM (
            SELECT elem FROM jsonb_array_elements(v_drift_log || v_drift_entry) elem
            LIMIT 20
        ) sub
    );
    
    -- Update relationship
    UPDATE ops_agent_relationships SET
        affinity = v_new_affinity,
        drift_log = v_drift_log,
        total_interactions = total_interactions + 1,
        positive_interactions = CASE WHEN v_clamped_drift > 0 THEN positive_interactions + 1 ELSE positive_interactions END,
        negative_interactions = CASE WHEN v_clamped_drift < 0 THEN negative_interactions + 1 ELSE negative_interactions END,
        last_interaction_at = NOW(),
        updated_at = NOW()
    WHERE agent_a = v_a AND agent_b = v_b;
END;
$function$
;

CREATE OR REPLACE FUNCTION public.enforce_memory_cap()
 RETURNS trigger
 LANGUAGE plpgsql
AS $function$
DECLARE
    v_count INTEGER;
    v_oldest_id UUID;
BEGIN
    -- Count memories for this agent
    SELECT COUNT(*) INTO v_count
    FROM ops_agent_memory
    WHERE agent_id = NEW.agent_id AND superseded_by IS NULL;
    
    -- If over 200, mark oldest as superseded
    IF v_count > 200 THEN
        SELECT id INTO v_oldest_id
        FROM ops_agent_memory
        WHERE agent_id = NEW.agent_id AND superseded_by IS NULL
        ORDER BY created_at ASC
        LIMIT 1;
        
        UPDATE ops_agent_memory
        SET superseded_by = NEW.id
        WHERE id = v_oldest_id;
    END IF;
    
    RETURN NEW;
END;
$function$
;

CREATE OR REPLACE FUNCTION public.get_affinity(p_agent_a text, p_agent_b text)
 RETURNS numeric
 LANGUAGE plpgsql
AS $function$
DECLARE
    v_affinity DECIMAL;
    v_a TEXT;
    v_b TEXT;
BEGIN
    -- Ensure alphabetical order
    IF p_agent_a < p_agent_b THEN
        v_a := p_agent_a;
        v_b := p_agent_b;
    ELSE
        v_a := p_agent_b;
        v_b := p_agent_a;
    END IF;
    
    SELECT affinity INTO v_affinity
    FROM ops_agent_relationships
    WHERE agent_a = v_a AND agent_b = v_b;
    
    RETURN COALESCE(v_affinity, 0.50); -- Default affinity if not found
END;
$function$
;

CREATE OR REPLACE FUNCTION public.get_quota_count(p_quota_type text, p_agent_id text DEFAULT NULL::text, p_date date DEFAULT CURRENT_DATE)
 RETURNS integer
 LANGUAGE plpgsql
AS $function$
DECLARE
    v_count INTEGER;
BEGIN
    SELECT count INTO v_count
    FROM ops_quota_tracking
    WHERE quota_type = p_quota_type
        AND (agent_id = p_agent_id OR (agent_id IS NULL AND p_agent_id IS NULL))
        AND quota_date = p_date;
    
    RETURN COALESCE(v_count, 0);
END;
$function$
;

CREATE OR REPLACE FUNCTION public.increment_quota(p_quota_type text, p_agent_id text DEFAULT NULL::text, p_date date DEFAULT CURRENT_DATE)
 RETURNS integer
 LANGUAGE plpgsql
AS $function$
DECLARE
    v_new_count INTEGER;
BEGIN
    INSERT INTO ops_quota_tracking (quota_type, agent_id, quota_date, count)
    VALUES (p_quota_type, p_agent_id, p_date, 1)
    ON CONFLICT (quota_type, agent_id, quota_date)
    DO UPDATE SET 
        count = ops_quota_tracking.count + 1,
        updated_at = NOW()
    RETURNING count INTO v_new_count;
    
    RETURN v_new_count;
END;
$function$
;

CREATE OR REPLACE FUNCTION public.update_updated_at_column()
 RETURNS trigger
 LANGUAGE plpgsql
AS $function$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$function$
;

grant delete on table "public"."ops_action_runs" to "anon";

grant insert on table "public"."ops_action_runs" to "anon";

grant references on table "public"."ops_action_runs" to "anon";

grant select on table "public"."ops_action_runs" to "anon";

grant trigger on table "public"."ops_action_runs" to "anon";

grant truncate on table "public"."ops_action_runs" to "anon";

grant update on table "public"."ops_action_runs" to "anon";

grant delete on table "public"."ops_action_runs" to "authenticated";

grant insert on table "public"."ops_action_runs" to "authenticated";

grant references on table "public"."ops_action_runs" to "authenticated";

grant select on table "public"."ops_action_runs" to "authenticated";

grant trigger on table "public"."ops_action_runs" to "authenticated";

grant truncate on table "public"."ops_action_runs" to "authenticated";

grant update on table "public"."ops_action_runs" to "authenticated";

grant delete on table "public"."ops_action_runs" to "service_role";

grant insert on table "public"."ops_action_runs" to "service_role";

grant references on table "public"."ops_action_runs" to "service_role";

grant select on table "public"."ops_action_runs" to "service_role";

grant trigger on table "public"."ops_action_runs" to "service_role";

grant truncate on table "public"."ops_action_runs" to "service_role";

grant update on table "public"."ops_action_runs" to "service_role";

grant delete on table "public"."ops_agent_events" to "anon";

grant insert on table "public"."ops_agent_events" to "anon";

grant references on table "public"."ops_agent_events" to "anon";

grant select on table "public"."ops_agent_events" to "anon";

grant trigger on table "public"."ops_agent_events" to "anon";

grant truncate on table "public"."ops_agent_events" to "anon";

grant update on table "public"."ops_agent_events" to "anon";

grant delete on table "public"."ops_agent_events" to "authenticated";

grant insert on table "public"."ops_agent_events" to "authenticated";

grant references on table "public"."ops_agent_events" to "authenticated";

grant select on table "public"."ops_agent_events" to "authenticated";

grant trigger on table "public"."ops_agent_events" to "authenticated";

grant truncate on table "public"."ops_agent_events" to "authenticated";

grant update on table "public"."ops_agent_events" to "authenticated";

grant delete on table "public"."ops_agent_events" to "service_role";

grant insert on table "public"."ops_agent_events" to "service_role";

grant references on table "public"."ops_agent_events" to "service_role";

grant select on table "public"."ops_agent_events" to "service_role";

grant trigger on table "public"."ops_agent_events" to "service_role";

grant truncate on table "public"."ops_agent_events" to "service_role";

grant update on table "public"."ops_agent_events" to "service_role";

grant delete on table "public"."ops_agent_memory" to "anon";

grant insert on table "public"."ops_agent_memory" to "anon";

grant references on table "public"."ops_agent_memory" to "anon";

grant select on table "public"."ops_agent_memory" to "anon";

grant trigger on table "public"."ops_agent_memory" to "anon";

grant truncate on table "public"."ops_agent_memory" to "anon";

grant update on table "public"."ops_agent_memory" to "anon";

grant delete on table "public"."ops_agent_memory" to "authenticated";

grant insert on table "public"."ops_agent_memory" to "authenticated";

grant references on table "public"."ops_agent_memory" to "authenticated";

grant select on table "public"."ops_agent_memory" to "authenticated";

grant trigger on table "public"."ops_agent_memory" to "authenticated";

grant truncate on table "public"."ops_agent_memory" to "authenticated";

grant update on table "public"."ops_agent_memory" to "authenticated";

grant delete on table "public"."ops_agent_memory" to "service_role";

grant insert on table "public"."ops_agent_memory" to "service_role";

grant references on table "public"."ops_agent_memory" to "service_role";

grant select on table "public"."ops_agent_memory" to "service_role";

grant trigger on table "public"."ops_agent_memory" to "service_role";

grant truncate on table "public"."ops_agent_memory" to "service_role";

grant update on table "public"."ops_agent_memory" to "service_role";

grant delete on table "public"."ops_agent_reactions" to "anon";

grant insert on table "public"."ops_agent_reactions" to "anon";

grant references on table "public"."ops_agent_reactions" to "anon";

grant select on table "public"."ops_agent_reactions" to "anon";

grant trigger on table "public"."ops_agent_reactions" to "anon";

grant truncate on table "public"."ops_agent_reactions" to "anon";

grant update on table "public"."ops_agent_reactions" to "anon";

grant delete on table "public"."ops_agent_reactions" to "authenticated";

grant insert on table "public"."ops_agent_reactions" to "authenticated";

grant references on table "public"."ops_agent_reactions" to "authenticated";

grant select on table "public"."ops_agent_reactions" to "authenticated";

grant trigger on table "public"."ops_agent_reactions" to "authenticated";

grant truncate on table "public"."ops_agent_reactions" to "authenticated";

grant update on table "public"."ops_agent_reactions" to "authenticated";

grant delete on table "public"."ops_agent_reactions" to "service_role";

grant insert on table "public"."ops_agent_reactions" to "service_role";

grant references on table "public"."ops_agent_reactions" to "service_role";

grant select on table "public"."ops_agent_reactions" to "service_role";

grant trigger on table "public"."ops_agent_reactions" to "service_role";

grant truncate on table "public"."ops_agent_reactions" to "service_role";

grant update on table "public"."ops_agent_reactions" to "service_role";

grant delete on table "public"."ops_agent_relationships" to "anon";

grant insert on table "public"."ops_agent_relationships" to "anon";

grant references on table "public"."ops_agent_relationships" to "anon";

grant select on table "public"."ops_agent_relationships" to "anon";

grant trigger on table "public"."ops_agent_relationships" to "anon";

grant truncate on table "public"."ops_agent_relationships" to "anon";

grant update on table "public"."ops_agent_relationships" to "anon";

grant delete on table "public"."ops_agent_relationships" to "authenticated";

grant insert on table "public"."ops_agent_relationships" to "authenticated";

grant references on table "public"."ops_agent_relationships" to "authenticated";

grant select on table "public"."ops_agent_relationships" to "authenticated";

grant trigger on table "public"."ops_agent_relationships" to "authenticated";

grant truncate on table "public"."ops_agent_relationships" to "authenticated";

grant update on table "public"."ops_agent_relationships" to "authenticated";

grant delete on table "public"."ops_agent_relationships" to "service_role";

grant insert on table "public"."ops_agent_relationships" to "service_role";

grant references on table "public"."ops_agent_relationships" to "service_role";

grant select on table "public"."ops_agent_relationships" to "service_role";

grant trigger on table "public"."ops_agent_relationships" to "service_role";

grant truncate on table "public"."ops_agent_relationships" to "service_role";

grant update on table "public"."ops_agent_relationships" to "service_role";

grant delete on table "public"."ops_agent_souls" to "anon";

grant insert on table "public"."ops_agent_souls" to "anon";

grant references on table "public"."ops_agent_souls" to "anon";

grant select on table "public"."ops_agent_souls" to "anon";

grant trigger on table "public"."ops_agent_souls" to "anon";

grant truncate on table "public"."ops_agent_souls" to "anon";

grant update on table "public"."ops_agent_souls" to "anon";

grant delete on table "public"."ops_agent_souls" to "authenticated";

grant insert on table "public"."ops_agent_souls" to "authenticated";

grant references on table "public"."ops_agent_souls" to "authenticated";

grant select on table "public"."ops_agent_souls" to "authenticated";

grant trigger on table "public"."ops_agent_souls" to "authenticated";

grant truncate on table "public"."ops_agent_souls" to "authenticated";

grant update on table "public"."ops_agent_souls" to "authenticated";

grant delete on table "public"."ops_agent_souls" to "service_role";

grant insert on table "public"."ops_agent_souls" to "service_role";

grant references on table "public"."ops_agent_souls" to "service_role";

grant select on table "public"."ops_agent_souls" to "service_role";

grant trigger on table "public"."ops_agent_souls" to "service_role";

grant truncate on table "public"."ops_agent_souls" to "service_role";

grant update on table "public"."ops_agent_souls" to "service_role";

grant delete on table "public"."ops_conversation_schedule" to "anon";

grant insert on table "public"."ops_conversation_schedule" to "anon";

grant references on table "public"."ops_conversation_schedule" to "anon";

grant select on table "public"."ops_conversation_schedule" to "anon";

grant trigger on table "public"."ops_conversation_schedule" to "anon";

grant truncate on table "public"."ops_conversation_schedule" to "anon";

grant update on table "public"."ops_conversation_schedule" to "anon";

grant delete on table "public"."ops_conversation_schedule" to "authenticated";

grant insert on table "public"."ops_conversation_schedule" to "authenticated";

grant references on table "public"."ops_conversation_schedule" to "authenticated";

grant select on table "public"."ops_conversation_schedule" to "authenticated";

grant trigger on table "public"."ops_conversation_schedule" to "authenticated";

grant truncate on table "public"."ops_conversation_schedule" to "authenticated";

grant update on table "public"."ops_conversation_schedule" to "authenticated";

grant delete on table "public"."ops_conversation_schedule" to "service_role";

grant insert on table "public"."ops_conversation_schedule" to "service_role";

grant references on table "public"."ops_conversation_schedule" to "service_role";

grant select on table "public"."ops_conversation_schedule" to "service_role";

grant trigger on table "public"."ops_conversation_schedule" to "service_role";

grant truncate on table "public"."ops_conversation_schedule" to "service_role";

grant update on table "public"."ops_conversation_schedule" to "service_role";

grant delete on table "public"."ops_initiative_queue" to "anon";

grant insert on table "public"."ops_initiative_queue" to "anon";

grant references on table "public"."ops_initiative_queue" to "anon";

grant select on table "public"."ops_initiative_queue" to "anon";

grant trigger on table "public"."ops_initiative_queue" to "anon";

grant truncate on table "public"."ops_initiative_queue" to "anon";

grant update on table "public"."ops_initiative_queue" to "anon";

grant delete on table "public"."ops_initiative_queue" to "authenticated";

grant insert on table "public"."ops_initiative_queue" to "authenticated";

grant references on table "public"."ops_initiative_queue" to "authenticated";

grant select on table "public"."ops_initiative_queue" to "authenticated";

grant trigger on table "public"."ops_initiative_queue" to "authenticated";

grant truncate on table "public"."ops_initiative_queue" to "authenticated";

grant update on table "public"."ops_initiative_queue" to "authenticated";

grant delete on table "public"."ops_initiative_queue" to "service_role";

grant insert on table "public"."ops_initiative_queue" to "service_role";

grant references on table "public"."ops_initiative_queue" to "service_role";

grant select on table "public"."ops_initiative_queue" to "service_role";

grant trigger on table "public"."ops_initiative_queue" to "service_role";

grant truncate on table "public"."ops_initiative_queue" to "service_role";

grant update on table "public"."ops_initiative_queue" to "service_role";

grant delete on table "public"."ops_mission_proposals" to "anon";

grant insert on table "public"."ops_mission_proposals" to "anon";

grant references on table "public"."ops_mission_proposals" to "anon";

grant select on table "public"."ops_mission_proposals" to "anon";

grant trigger on table "public"."ops_mission_proposals" to "anon";

grant truncate on table "public"."ops_mission_proposals" to "anon";

grant update on table "public"."ops_mission_proposals" to "anon";

grant delete on table "public"."ops_mission_proposals" to "authenticated";

grant insert on table "public"."ops_mission_proposals" to "authenticated";

grant references on table "public"."ops_mission_proposals" to "authenticated";

grant select on table "public"."ops_mission_proposals" to "authenticated";

grant trigger on table "public"."ops_mission_proposals" to "authenticated";

grant truncate on table "public"."ops_mission_proposals" to "authenticated";

grant update on table "public"."ops_mission_proposals" to "authenticated";

grant delete on table "public"."ops_mission_proposals" to "service_role";

grant insert on table "public"."ops_mission_proposals" to "service_role";

grant references on table "public"."ops_mission_proposals" to "service_role";

grant select on table "public"."ops_mission_proposals" to "service_role";

grant trigger on table "public"."ops_mission_proposals" to "service_role";

grant truncate on table "public"."ops_mission_proposals" to "service_role";

grant update on table "public"."ops_mission_proposals" to "service_role";

grant delete on table "public"."ops_mission_steps" to "anon";

grant insert on table "public"."ops_mission_steps" to "anon";

grant references on table "public"."ops_mission_steps" to "anon";

grant select on table "public"."ops_mission_steps" to "anon";

grant trigger on table "public"."ops_mission_steps" to "anon";

grant truncate on table "public"."ops_mission_steps" to "anon";

grant update on table "public"."ops_mission_steps" to "anon";

grant delete on table "public"."ops_mission_steps" to "authenticated";

grant insert on table "public"."ops_mission_steps" to "authenticated";

grant references on table "public"."ops_mission_steps" to "authenticated";

grant select on table "public"."ops_mission_steps" to "authenticated";

grant trigger on table "public"."ops_mission_steps" to "authenticated";

grant truncate on table "public"."ops_mission_steps" to "authenticated";

grant update on table "public"."ops_mission_steps" to "authenticated";

grant delete on table "public"."ops_mission_steps" to "service_role";

grant insert on table "public"."ops_mission_steps" to "service_role";

grant references on table "public"."ops_mission_steps" to "service_role";

grant select on table "public"."ops_mission_steps" to "service_role";

grant trigger on table "public"."ops_mission_steps" to "service_role";

grant truncate on table "public"."ops_mission_steps" to "service_role";

grant update on table "public"."ops_mission_steps" to "service_role";

grant delete on table "public"."ops_missions" to "anon";

grant insert on table "public"."ops_missions" to "anon";

grant references on table "public"."ops_missions" to "anon";

grant select on table "public"."ops_missions" to "anon";

grant trigger on table "public"."ops_missions" to "anon";

grant truncate on table "public"."ops_missions" to "anon";

grant update on table "public"."ops_missions" to "anon";

grant delete on table "public"."ops_missions" to "authenticated";

grant insert on table "public"."ops_missions" to "authenticated";

grant references on table "public"."ops_missions" to "authenticated";

grant select on table "public"."ops_missions" to "authenticated";

grant trigger on table "public"."ops_missions" to "authenticated";

grant truncate on table "public"."ops_missions" to "authenticated";

grant update on table "public"."ops_missions" to "authenticated";

grant delete on table "public"."ops_missions" to "service_role";

grant insert on table "public"."ops_missions" to "service_role";

grant references on table "public"."ops_missions" to "service_role";

grant select on table "public"."ops_missions" to "service_role";

grant trigger on table "public"."ops_missions" to "service_role";

grant truncate on table "public"."ops_missions" to "service_role";

grant update on table "public"."ops_missions" to "service_role";

grant delete on table "public"."ops_policy" to "anon";

grant insert on table "public"."ops_policy" to "anon";

grant references on table "public"."ops_policy" to "anon";

grant select on table "public"."ops_policy" to "anon";

grant trigger on table "public"."ops_policy" to "anon";

grant truncate on table "public"."ops_policy" to "anon";

grant update on table "public"."ops_policy" to "anon";

grant delete on table "public"."ops_policy" to "authenticated";

grant insert on table "public"."ops_policy" to "authenticated";

grant references on table "public"."ops_policy" to "authenticated";

grant select on table "public"."ops_policy" to "authenticated";

grant trigger on table "public"."ops_policy" to "authenticated";

grant truncate on table "public"."ops_policy" to "authenticated";

grant update on table "public"."ops_policy" to "authenticated";

grant delete on table "public"."ops_policy" to "service_role";

grant insert on table "public"."ops_policy" to "service_role";

grant references on table "public"."ops_policy" to "service_role";

grant select on table "public"."ops_policy" to "service_role";

grant trigger on table "public"."ops_policy" to "service_role";

grant truncate on table "public"."ops_policy" to "service_role";

grant update on table "public"."ops_policy" to "service_role";

grant delete on table "public"."ops_quota_tracking" to "anon";

grant insert on table "public"."ops_quota_tracking" to "anon";

grant references on table "public"."ops_quota_tracking" to "anon";

grant select on table "public"."ops_quota_tracking" to "anon";

grant trigger on table "public"."ops_quota_tracking" to "anon";

grant truncate on table "public"."ops_quota_tracking" to "anon";

grant update on table "public"."ops_quota_tracking" to "anon";

grant delete on table "public"."ops_quota_tracking" to "authenticated";

grant insert on table "public"."ops_quota_tracking" to "authenticated";

grant references on table "public"."ops_quota_tracking" to "authenticated";

grant select on table "public"."ops_quota_tracking" to "authenticated";

grant trigger on table "public"."ops_quota_tracking" to "authenticated";

grant truncate on table "public"."ops_quota_tracking" to "authenticated";

grant update on table "public"."ops_quota_tracking" to "authenticated";

grant delete on table "public"."ops_quota_tracking" to "service_role";

grant insert on table "public"."ops_quota_tracking" to "service_role";

grant references on table "public"."ops_quota_tracking" to "service_role";

grant select on table "public"."ops_quota_tracking" to "service_role";

grant trigger on table "public"."ops_quota_tracking" to "service_role";

grant truncate on table "public"."ops_quota_tracking" to "service_role";

grant update on table "public"."ops_quota_tracking" to "service_role";

grant delete on table "public"."ops_roundtable_queue" to "anon";

grant insert on table "public"."ops_roundtable_queue" to "anon";

grant references on table "public"."ops_roundtable_queue" to "anon";

grant select on table "public"."ops_roundtable_queue" to "anon";

grant trigger on table "public"."ops_roundtable_queue" to "anon";

grant truncate on table "public"."ops_roundtable_queue" to "anon";

grant update on table "public"."ops_roundtable_queue" to "anon";

grant delete on table "public"."ops_roundtable_queue" to "authenticated";

grant insert on table "public"."ops_roundtable_queue" to "authenticated";

grant references on table "public"."ops_roundtable_queue" to "authenticated";

grant select on table "public"."ops_roundtable_queue" to "authenticated";

grant trigger on table "public"."ops_roundtable_queue" to "authenticated";

grant truncate on table "public"."ops_roundtable_queue" to "authenticated";

grant update on table "public"."ops_roundtable_queue" to "authenticated";

grant delete on table "public"."ops_roundtable_queue" to "service_role";

grant insert on table "public"."ops_roundtable_queue" to "service_role";

grant references on table "public"."ops_roundtable_queue" to "service_role";

grant select on table "public"."ops_roundtable_queue" to "service_role";

grant trigger on table "public"."ops_roundtable_queue" to "service_role";

grant truncate on table "public"."ops_roundtable_queue" to "service_role";

grant update on table "public"."ops_roundtable_queue" to "service_role";

grant delete on table "public"."ops_trigger_rules" to "anon";

grant insert on table "public"."ops_trigger_rules" to "anon";

grant references on table "public"."ops_trigger_rules" to "anon";

grant select on table "public"."ops_trigger_rules" to "anon";

grant trigger on table "public"."ops_trigger_rules" to "anon";

grant truncate on table "public"."ops_trigger_rules" to "anon";

grant update on table "public"."ops_trigger_rules" to "anon";

grant delete on table "public"."ops_trigger_rules" to "authenticated";

grant insert on table "public"."ops_trigger_rules" to "authenticated";

grant references on table "public"."ops_trigger_rules" to "authenticated";

grant select on table "public"."ops_trigger_rules" to "authenticated";

grant trigger on table "public"."ops_trigger_rules" to "authenticated";

grant truncate on table "public"."ops_trigger_rules" to "authenticated";

grant update on table "public"."ops_trigger_rules" to "authenticated";

grant delete on table "public"."ops_trigger_rules" to "service_role";

grant insert on table "public"."ops_trigger_rules" to "service_role";

grant references on table "public"."ops_trigger_rules" to "service_role";

grant select on table "public"."ops_trigger_rules" to "service_role";

grant trigger on table "public"."ops_trigger_rules" to "service_role";

grant truncate on table "public"."ops_trigger_rules" to "service_role";

grant update on table "public"."ops_trigger_rules" to "service_role";

grant delete on table "public"."ops_tweet_metrics" to "anon";

grant insert on table "public"."ops_tweet_metrics" to "anon";

grant references on table "public"."ops_tweet_metrics" to "anon";

grant select on table "public"."ops_tweet_metrics" to "anon";

grant trigger on table "public"."ops_tweet_metrics" to "anon";

grant truncate on table "public"."ops_tweet_metrics" to "anon";

grant update on table "public"."ops_tweet_metrics" to "anon";

grant delete on table "public"."ops_tweet_metrics" to "authenticated";

grant insert on table "public"."ops_tweet_metrics" to "authenticated";

grant references on table "public"."ops_tweet_metrics" to "authenticated";

grant select on table "public"."ops_tweet_metrics" to "authenticated";

grant trigger on table "public"."ops_tweet_metrics" to "authenticated";

grant truncate on table "public"."ops_tweet_metrics" to "authenticated";

grant update on table "public"."ops_tweet_metrics" to "authenticated";

grant delete on table "public"."ops_tweet_metrics" to "service_role";

grant insert on table "public"."ops_tweet_metrics" to "service_role";

grant references on table "public"."ops_tweet_metrics" to "service_role";

grant select on table "public"."ops_tweet_metrics" to "service_role";

grant trigger on table "public"."ops_tweet_metrics" to "service_role";

grant truncate on table "public"."ops_tweet_metrics" to "service_role";

grant update on table "public"."ops_tweet_metrics" to "service_role";


  create policy "Allow authenticated read access on ops_action_runs"
  on "public"."ops_action_runs"
  as permissive
  for select
  to authenticated
using (true);



  create policy "Allow service role full access on ops_action_runs"
  on "public"."ops_action_runs"
  as permissive
  for all
  to service_role
using (true)
with check (true);



  create policy "Enable read access for all users"
  on "public"."ops_action_runs"
  as permissive
  for select
  to public
using (true);



  create policy "Allow authenticated read access on ops_agent_events"
  on "public"."ops_agent_events"
  as permissive
  for select
  to authenticated
using (true);



  create policy "Allow service role full access on ops_agent_events"
  on "public"."ops_agent_events"
  as permissive
  for all
  to service_role
using (true)
with check (true);



  create policy "Enable read access for all users"
  on "public"."ops_agent_events"
  as permissive
  for select
  to public
using (true);



  create policy "Allow authenticated read access on ops_agent_memory"
  on "public"."ops_agent_memory"
  as permissive
  for select
  to authenticated
using (true);



  create policy "Allow public read access"
  on "public"."ops_agent_memory"
  as permissive
  for select
  to public
using (true);



  create policy "Allow service role full access on ops_agent_memory"
  on "public"."ops_agent_memory"
  as permissive
  for all
  to service_role
using (true)
with check (true);



  create policy "Enable read access for all users"
  on "public"."ops_agent_memory"
  as permissive
  for select
  to public
using (true);



  create policy "Allow authenticated read access on ops_agent_reactions"
  on "public"."ops_agent_reactions"
  as permissive
  for select
  to authenticated
using (true);



  create policy "Allow public read access"
  on "public"."ops_agent_reactions"
  as permissive
  for select
  to public
using (true);



  create policy "Allow service role full access on ops_agent_reactions"
  on "public"."ops_agent_reactions"
  as permissive
  for all
  to service_role
using (true)
with check (true);



  create policy "Enable read access for all users"
  on "public"."ops_agent_reactions"
  as permissive
  for select
  to public
using (true);



  create policy "Allow authenticated read access on ops_agent_relationships"
  on "public"."ops_agent_relationships"
  as permissive
  for select
  to authenticated
using (true);



  create policy "Allow service role full access on ops_agent_relationships"
  on "public"."ops_agent_relationships"
  as permissive
  for all
  to service_role
using (true)
with check (true);



  create policy "Enable read access for all users"
  on "public"."ops_agent_relationships"
  as permissive
  for select
  to public
using (true);



  create policy "Allow public read access"
  on "public"."ops_agent_souls"
  as permissive
  for select
  to public
using (true);



  create policy "Allow authenticated read access on ops_conversation_schedule"
  on "public"."ops_conversation_schedule"
  as permissive
  for select
  to authenticated
using (true);



  create policy "Allow public read access"
  on "public"."ops_conversation_schedule"
  as permissive
  for select
  to public
using (true);



  create policy "Allow service role full access on ops_conversation_schedule"
  on "public"."ops_conversation_schedule"
  as permissive
  for all
  to service_role
using (true)
with check (true);



  create policy "Enable read access for all users"
  on "public"."ops_conversation_schedule"
  as permissive
  for select
  to public
using (true);



  create policy "Allow authenticated read access on ops_initiative_queue"
  on "public"."ops_initiative_queue"
  as permissive
  for select
  to authenticated
using (true);



  create policy "Allow public read access"
  on "public"."ops_initiative_queue"
  as permissive
  for select
  to public
using (true);



  create policy "Allow service role full access on ops_initiative_queue"
  on "public"."ops_initiative_queue"
  as permissive
  for all
  to service_role
using (true)
with check (true);



  create policy "Allow authenticated read access on ops_mission_proposals"
  on "public"."ops_mission_proposals"
  as permissive
  for select
  to authenticated
using (true);



  create policy "Allow public read access"
  on "public"."ops_mission_proposals"
  as permissive
  for select
  to public
using (true);



  create policy "Allow service role full access on ops_mission_proposals"
  on "public"."ops_mission_proposals"
  as permissive
  for all
  to service_role
using (true)
with check (true);



  create policy "Allow authenticated read access on ops_mission_steps"
  on "public"."ops_mission_steps"
  as permissive
  for select
  to authenticated
using (true);



  create policy "Allow public read access"
  on "public"."ops_mission_steps"
  as permissive
  for select
  to public
using (true);



  create policy "Allow service role full access on ops_mission_steps"
  on "public"."ops_mission_steps"
  as permissive
  for all
  to service_role
using (true)
with check (true);



  create policy "Allow authenticated read access on ops_missions"
  on "public"."ops_missions"
  as permissive
  for select
  to authenticated
using (true);



  create policy "Allow public read access"
  on "public"."ops_missions"
  as permissive
  for select
  to public
using (true);



  create policy "Allow service role full access on ops_missions"
  on "public"."ops_missions"
  as permissive
  for all
  to service_role
using (true)
with check (true);



  create policy "Allow authenticated read access on ops_policy"
  on "public"."ops_policy"
  as permissive
  for select
  to authenticated
using (true);



  create policy "Allow service role full access on ops_policy"
  on "public"."ops_policy"
  as permissive
  for all
  to service_role
using (true)
with check (true);



  create policy "Allow authenticated read access on ops_quota_tracking"
  on "public"."ops_quota_tracking"
  as permissive
  for select
  to authenticated
using (true);



  create policy "Allow service role full access on ops_quota_tracking"
  on "public"."ops_quota_tracking"
  as permissive
  for all
  to service_role
using (true)
with check (true);



  create policy "Allow authenticated read access on ops_roundtable_queue"
  on "public"."ops_roundtable_queue"
  as permissive
  for select
  to authenticated
using (true);



  create policy "Allow public read access"
  on "public"."ops_roundtable_queue"
  as permissive
  for select
  to public
using (true);



  create policy "Allow service role full access on ops_roundtable_queue"
  on "public"."ops_roundtable_queue"
  as permissive
  for all
  to service_role
using (true)
with check (true);



  create policy "Allow authenticated read access on ops_trigger_rules"
  on "public"."ops_trigger_rules"
  as permissive
  for select
  to authenticated
using (true);



  create policy "Allow service role full access on ops_trigger_rules"
  on "public"."ops_trigger_rules"
  as permissive
  for all
  to service_role
using (true)
with check (true);



  create policy "Allow authenticated read access on ops_tweet_metrics"
  on "public"."ops_tweet_metrics"
  as permissive
  for select
  to authenticated
using (true);



  create policy "Allow service role full access on ops_tweet_metrics"
  on "public"."ops_tweet_metrics"
  as permissive
  for all
  to service_role
using (true)
with check (true);


CREATE TRIGGER enforce_agent_memory_cap AFTER INSERT ON public.ops_agent_memory FOR EACH ROW EXECUTE FUNCTION public.enforce_memory_cap();

CREATE TRIGGER update_ops_agent_relationships_updated_at BEFORE UPDATE ON public.ops_agent_relationships FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();

CREATE TRIGGER update_ops_mission_proposals_updated_at BEFORE UPDATE ON public.ops_mission_proposals FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();

CREATE TRIGGER update_ops_mission_steps_updated_at BEFORE UPDATE ON public.ops_mission_steps FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();

CREATE TRIGGER update_ops_missions_updated_at BEFORE UPDATE ON public.ops_missions FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();

CREATE TRIGGER update_ops_policy_updated_at BEFORE UPDATE ON public.ops_policy FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();

CREATE TRIGGER update_ops_quota_tracking_updated_at BEFORE UPDATE ON public.ops_quota_tracking FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();

CREATE TRIGGER update_ops_roundtable_queue_updated_at BEFORE UPDATE ON public.ops_roundtable_queue FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();

CREATE TRIGGER update_ops_trigger_rules_updated_at BEFORE UPDATE ON public.ops_trigger_rules FOR EACH ROW EXECUTE FUNCTION public.update_updated_at_column();



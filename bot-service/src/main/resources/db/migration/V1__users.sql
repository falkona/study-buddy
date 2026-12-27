CREATE TABLE IF NOT EXISTS app_user (
    id bigint PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    telegram_id bigint NOT NULL UNIQUE,
    chat_id bigint NOT NULL,
    username varchar(32),
    display_name varchar(240),
    about varchar(300),
    timezone varchar(64) NOT NULL,
    digest_hour integer NOT NULL,
    always_digest boolean NOT NULL,
    status varchar(16) NOT NULL DEFAULT 'ONBOARDING',
    consent_at timestamptz,
    created_at timestamptz NOT NULL,
    CONSTRAINT chk_digest_hour CHECK (digest_hour BETWEEN 0 AND 23),
    CONSTRAINT chk_status CHECK (status IN ('ONBOARDING', 'ACTIVE', 'PAUSED', 'BLOCKEDBOT', 'HIDDEN'))
);
CREATE TABLE IF NOT EXISTS dialog_state (
    user_id bigint PRIMARY KEY REFERENCES app_user (id),
    current_state varchar(32) NOT NULL,
    payload jsonb,
    updated_at timestamptz NOT NULL
);
CREATE TABLE IF NOT EXISTS poller_state (
    id integer PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    last_update_id bigint NOT NULL
);
CREATE TABLE IF NOT EXISTS processed_update (
    update_id bigint PRIMARY KEY,
    processed_at timestamptz NOT NULL
);
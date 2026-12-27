CREATE TYPE status_type AS ENUM ('ACTIVE', 'PENDING', 'ANSWERED');
CREATE TYPE state_type AS ENUM ('ACTIVE', 'DRAFT');
CREATE TABLE IF NOT EXISTS app_user (
    id integer PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    telegram_id bigint NOT NULL UNIQUE,
    chat_id varchar(32),
    username varchar(32),
    display_name varchar(130),
    about varchar(300),
    timezone varchar(64) NOT NULL,
    digest_hour integer,
    always_digest boolean,
    status status_type,
    consent_at date,
    created_at date,
    CONSTRAINT check_digest_hour CHECK (digest_hour BETWEEN 0 AND 23)
);
CREATE TABLE IF NOT EXISTS dialog_state (
    user_id bigint PRIMARY KEY REFERENCES app_user (id),
    state state_type,
    payload jsonb,
    updated_at timestamp
);
CREATE TABLE IF NOT EXISTS poller_state (
    id integer PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    last_update_id bigint NOT NULL
);
CREATE TABLE IF NOT EXISTS processed_update (
    update_id bigint PRIMARY KEY,
    processed_at timestamp
)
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
    status varchar(16) NOT NULL DEFAULT 'ACTIVE',
    consent_at timestamptz,
    created_at timestamptz NOT NULL,
    CONSTRAINT chk_digest_hour CHECK (digest_hour BETWEEN 0 AND 23),
    CONSTRAINT chk_status CHECK (status IN ('ACTIVE', 'BLOCKED'))
);
CREATE TABLE IF NOT EXISTS dialog_state (
    user_id bigint PRIMARY KEY REFERENCES app_user (id),
    current_state varchar(32) NOT NULL,
    payload jsonb,
    updated_at timestamptz NOT NULL
);
CREATE TABLE IF NOT EXISTS profile (
    user_id bigint PRIMARY KEY REFERENCES app_user (id),
    course_url varchar(128) NOT NULL,
    course_title varchar(128) NOT NULL,
    status varchar(16) NOT NULL DEFAULT 'DRAFT',
    search_type varchar(16) NOT NULL DEFAULT 'URL_MATCH',
    created_at timestamptz NOT NULL,
    CONSTRAINT chk_status CHECK (status IN ('DRAFT', 'ACTIVE', 'INACTIVE')),
    CONSTRAINT chk_search_type CHECK (search_type IN ('URL_MATCH', 'SIMILAR'))
);
CREATE TABLE IF NOT EXISTS contact_request (
    id bigint PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    from_profile_id bigint REFERENCES app_user (id),
    to_profile_id bigint REFERENCES app_user (id),
    status varchar(16) DEFAULT 'PENDING',
    created_at timestamptz NOT NULL,
    decided_at timestamptz NOT NULL,
    CONSTRAINT chk_status CHECK (status IN ('PENDING', 'ACCEPTED', 'DECLINED'))
);
CREATE TABLE IF NOT EXISTS complaint (
    id bigint PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    author_id bigint REFERENCES app_user (id),
    target_profile_id bigint REFERENCES app_user (id),
    reason varchar(300),
    resolution varchar(16),
    created_at timestamptz NOT NULL,
    CONSTRAINT chk_resolution CHECK (resolution IN ('NEW', 'USER_BLOCKED', 'DECLINED'))
);
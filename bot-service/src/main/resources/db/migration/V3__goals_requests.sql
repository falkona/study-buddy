CREATE TABLE learning_goal (
                               id           bigint PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
                               user_id      bigint NOT NULL REFERENCES app_user (id),
                               skill_id     bigint REFERENCES skill (id),
                               custom_skill varchar(64),
                               platform_id  bigint NOT NULL REFERENCES platform (id),
                               course_title varchar(120),
                               course_key   varchar(255),
                               level        varchar(16) NOT NULL,
                               formats      text NOT NULL,
                               status       varchar(16) NOT NULL DEFAULT 'ACTIVE',
                               version      bigint NOT NULL DEFAULT 1,
                               created_at   timestamptz NOT NULL,
                               updated_at   timestamptz NOT NULL,
                               CONSTRAINT chk_goal_skill CHECK (num_nonnulls(skill_id, custom_skill) = 1),
                               CONSTRAINT chk_goal_status CHECK (status IN ('ACTIVE', 'PAUSED', 'COMPLETED'))
);

CREATE UNIQUE INDEX uq_goal_active_user_skill
    ON learning_goal (user_id, skill_id)
    WHERE status = 'ACTIVE';

CREATE TABLE connection_request (
                                    id           bigint PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
                                    from_user_id bigint NOT NULL REFERENCES app_user (id),
                                    to_user_id   bigint NOT NULL REFERENCES app_user (id),
                                    from_goal_id bigint NOT NULL REFERENCES learning_goal (id),
                                    to_goal_id   bigint NOT NULL REFERENCES learning_goal (id),
                                    message      varchar(500),
                                    status       varchar(16) NOT NULL DEFAULT 'PENDING',
                                    created_at   timestamptz NOT NULL,
                                    decided_at   timestamptz,
                                    expires_at   timestamptz NOT NULL,
                                    CONSTRAINT chk_request_not_self CHECK (from_user_id <> to_user_id),
                                    CONSTRAINT chk_request_status CHECK (status IN ('PENDING', 'ACCEPTED', 'DECLINED', 'CANCELLED', 'EXPIRED'))
);

CREATE UNIQUE INDEX uq_request_pending_pair
    ON connection_request (LEAST(from_user_id, to_user_id), GREATEST(from_user_id, to_user_id))
    WHERE status = 'PENDING';

CREATE INDEX idx_request_status_expires
    ON connection_request (status, expires_at);

CREATE TABLE user_block (
                            user_id    bigint NOT NULL REFERENCES app_user (id),
                            target_id  bigint NOT NULL REFERENCES app_user (id),
                            created_at timestamptz NOT NULL,
                            PRIMARY KEY (user_id, target_id),
                            CONSTRAINT chk_block_not_self CHECK (user_id <> target_id)
);

CREATE TABLE report (
                        id          bigint PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
                        reporter_id bigint NOT NULL REFERENCES app_user (id),
                        target_id   bigint NOT NULL REFERENCES app_user (id),
                        reason      varchar(500),
                        created_at  timestamptz NOT NULL
);

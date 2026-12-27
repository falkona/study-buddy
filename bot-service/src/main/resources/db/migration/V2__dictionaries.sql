CREATE TABLE skill (
                       id    bigint PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
                       code  varchar(64)  NOT NULL,
                       title varchar(128) NOT NULL,
                       CONSTRAINT uq_skill_code UNIQUE (code)
);

CREATE TABLE skill_alias (
                             alias    varchar(64) PRIMARY KEY,
                             skill_id bigint NOT NULL REFERENCES skill (id),
                             CONSTRAINT chk_skill_alias_lower CHECK (alias = lower(alias))
);

CREATE TABLE platform (
                          id    bigint PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
                          code  varchar(32)  NOT NULL,
                          title varchar(128) NOT NULL,
                          CONSTRAINT uq_platform_code UNIQUE (code)
);

INSERT INTO platform (code, title) VALUES
                                       ('COURSERA', 'Coursera'),
                                       ('STEPIK', 'Stepik'),
                                       ('UDEMY', 'Udemy'),
                                       ('EDX', 'edX'),
                                       ('YANDEXPRACTICUM', 'Яндекс Практикум'),
                                       ('OTHER', 'Другая платформа'),
                                       ('SELF', 'Самостоятельно');

INSERT INTO skill (code, title) VALUES
                                    ('java', 'Java'),
                                    ('python', 'Python'),
                                    ('sql', 'SQL'),
                                    ('javascript', 'JavaScript'),
                                    ('qa', 'QA / тестирование');

INSERT INTO skill_alias (alias, skill_id)
SELECT a.alias, s.id
FROM (VALUES
          ('java', 'java'),
          ('java core', 'java'),
          ('джава', 'java'),
          ('python', 'python'),
          ('питон', 'python'),
          ('sql', 'sql'),
          ('javascript', 'javascript'),
          ('js', 'javascript'),
          ('qa', 'qa'),
          ('тестирование', 'qa')
     ) AS a (alias, skill_code)
         JOIN skill s ON s.code = a.skill_code;

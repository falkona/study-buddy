package com.studybuddy.bot.user;

import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.Instant;

@Entity
@Table(name="app_user")
@Getter
@Setter
@NoArgsConstructor
public class AppUser {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Setter(AccessLevel.NONE)
    private Long id;

    @Column(name = "telegram_id", nullable = false)
    private Long telegramId;

    @Column(name = "chat_id", nullable = false)
    private Long chatId;

    @Column(length = 32)
    private String username;

    @Column(name = "display_name", length = 240)
    private String displayName;

    @Column(length = 300)
    private String about;

    @Column(length = 64, nullable = false)
    private String timezone;

    @Column(name = "digest_hour", nullable = false)
    private Integer digestHour;

    @Column(name = "always_digest", nullable = false)
    private Boolean alwaysDigest;

    @Column(length = 16, nullable = false)
    private String status;

    @Column(name = "consent_at")
    private Instant consentAt;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt;
}

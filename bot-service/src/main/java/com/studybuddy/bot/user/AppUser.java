package com.studybuddy.bot.user;

import jakarta.persistence.*;

import java.math.BigInteger;
import java.time.LocalDateTime;

@Entity
@Table(name="app_user")
public class AppUser {

    @Id
    @GeneratedValue(strategy = GenerationType.AUTO)
    private BigInteger id;

    @Column(name = "telegram_id", nullable = false)
    private BigInteger telegramId;

    @Column(name = "chat_id", nullable = false)
    private BigInteger chatId;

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
    private LocalDateTime consentAt;

    @Column(name = "created_at", nullable = false)
    private LocalDateTime createdAt;

}

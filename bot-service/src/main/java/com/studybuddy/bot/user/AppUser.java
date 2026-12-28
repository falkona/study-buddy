package com.studybuddy.bot.user;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.Instant;

@Entity
@Table(name="app_user")
@NoArgsConstructor
public class AppUser {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Getter
    @Setter
    private Long id;

    @Column(name = "telegram_id", nullable = false)
    @Getter
    @Setter
    private Long telegramId;

    @Column(name = "chat_id", nullable = false)
    @Getter
    @Setter
    private Long chatId;

    @Column(length = 32)
    @Getter
    @Setter
    private String username;

    @Column(name = "display_name", length = 240)
    @Getter
    @Setter
    private String displayName;

    @Column(length = 300)
    @Getter
    @Setter
    private String about;

    @Column(length = 64, nullable = false)
    @Getter
    @Setter
    private String timezone;

    @Column(name = "digest_hour", nullable = false)
    @Getter
    @Setter
    private Integer digestHour;

    @Column(name = "always_digest", nullable = false)
    @Getter
    @Setter
    private Boolean alwaysDigest;

    @Column(length = 16, nullable = false)
    @Getter
    @Setter
    private String status;

    @Column(name = "consent_at")
    @Getter
    @Setter
    private Instant consentAt;

    @Column(name = "created_at", nullable = false)
    @Getter
    @Setter
    private Instant createdAt;

}

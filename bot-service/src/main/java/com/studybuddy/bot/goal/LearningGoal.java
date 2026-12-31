package com.studybuddy.bot.goal;

import jakarta.persistence.*;
import lombok.AccessLevel;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.Instant;

@Entity
@Table(name="learning_goal")
@Getter
@Setter
@NoArgsConstructor
public class LearningGoal {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Setter(AccessLevel.NONE)
    private Long id;

    @Column(name = "user_id", nullable = false)
    private Long userId;

    @Column(name = "skill_id")
    private Long skillId;

    @Column(name = "custom_skill", length = 64)
    private String customSkill;

    @Column(name = "platform_id", nullable = false)
    private Long platformId;

    @Column(name = "course_title", length = 120)
    private String courseTitle;

    @Column(name = "course_key")
    private String courseKey;

    @Column(nullable = false, length = 16)
    private String level;

    @Column(nullable = false)
    private String formats;

    @Column(nullable = false, length = 16)
    private String status;

    @Column(nullable = false)
    private Long version;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt;

    @Column(name = "updated_at", nullable = false)
    private Instant updatedAt;
}

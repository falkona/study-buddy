plugins {
    java
    id("org.springframework.boot") version "4.2.1"
    id("io.spring.dependency-management") version "1.1.7"
}

dependencies {
    implementation(project(":common-events"))
    implementation("org.springframework.boot:spring-boot-starter-web")
    implementation("org.springframework.boot:spring-boot-starter-data-jpa")
    implementation("org.springframework.boot:spring-boot-starter-validation:4.2.1")
    implementation("org.springframework.boot:spring-boot-actuator:4.2.1")
    implementation("org.flywaydb:flyway-core:13.15.0")
    testImplementation("org.springframework.boot:spring-boot-starter-test:4.2.1")
    testImplementation("org.testcontainers:testcontainers-junit-jupiter:2.0.5")
    testImplementation("org.testcontainers:testcontainers-postgresql:2.0.5")
    testImplementation("org.assertj:assertj-core:4.0.0-M1")
    runtimeOnly("org.postgresql:postgresql:42.7.15")
}
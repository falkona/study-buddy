plugins {
    java
    id("org.springframework.boot") version "4.2.1"
    id("io.spring.dependency-management") version "1.1.7"
}

dependencies {
    implementation(project(":common-events"))
}

tasks.bootJar {
    enabled = false
}
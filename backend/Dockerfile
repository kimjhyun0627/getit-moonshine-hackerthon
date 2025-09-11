FROM openjdk:21-jdk-slim

WORKDIR /app

# Gradle wrapper와 소스 코드 복사
COPY gradlew ./
COPY gradle gradle
COPY build.gradle settings.gradle ./
COPY src src

# 실행 권한 부여 및 빌드
RUN chmod +x ./gradlew
RUN ./gradlew build -x test --no-daemon

# 애플리케이션 실행
EXPOSE 3000
CMD ["java", "-jar", "build/libs/*.jar", "--spring.profiles.active=local"]


# 第一阶段：构建阶段
FROM maven:3.8-openjdk-17 AS builder
WORKDIR /build
COPY pom.xml .
RUN mvn dependency:go-offline -B
COPY src ./src
RUN mvn clean package -DskipTests

# 第二阶段（推荐使用 Eclipse Temurin）
FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=builder /build/target/*.jar ./app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/app.jar", "--spring.profiles.active=dev"]

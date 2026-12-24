
# Stage 1: Build Java application
FROM maven:3.8.8-eclipse-temurin-8 AS build

WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn clean package -DskipTests

# Stage 2: Run Java application
FROM eclipse-temurin:8-jre

WORKDIR /app

COPY --from=build /app/target/01-maven-web-app-1.0-SNAPSHOT.jar app.jar

CMD ["java", "-cp", "app.jar", "in.ashokit.App"]

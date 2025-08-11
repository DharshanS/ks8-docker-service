# ---------- Build stage ----------
FROM maven:3.9.4-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
# Download dependencies (speeds up rebuilds)
RUN mvn -B -q dependency:go-offline

COPY src ./src
# Build jar (skip tests for faster iteration; remove -DskipTests for CI)
RUN mvn -B -q clean package -DskipTests

# ---------- Run stage ----------
FROM eclipse-temurin:17-jre-jammy
ARG JAR_FILE=target/*.jar
WORKDIR /app
COPY --from=build /app/target/ks8-docker-service-0.0.1.jar app.jar

# Optional: run as non-root
RUN addgroup --system app && adduser --system --ingroup app app
USER app

EXPOSE 8080
ENTRYPOINT ["java","-jar","/app/app.jar"]

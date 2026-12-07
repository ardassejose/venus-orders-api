# syntax=docker/dockerfile:1

# ---------- Stage 1: build ----------
FROM eclipse-temurin:25-jdk AS build
WORKDIR /app

# Wrapper e arquivos de build (cache de dependências só invalida se mudarem)
COPY gradlew .
COPY gradle ./gradle
COPY build.gradle* settings.gradle* gradle.properties* ./
RUN chmod +x gradlew
RUN --mount=type=cache,target=/root/.gradle \
    ./gradlew dependencies --no-daemon > /dev/null

COPY src ./src
RUN --mount=type=cache,target=/root/.gradle \
    ./gradlew bootJar -x test --no-daemon \
    && cp "$(ls build/libs/*.jar | grep -v plain | head -n 1)" app.jar

# ---------- Stage 2: runtime ----------
FROM eclipse-temurin:25-jre-alpine
WORKDIR /app

# Usuário sem privilégios
RUN addgroup -S venus-user && adduser -S venus-user -G venus-user

COPY --from=build --chown=venus-user:venus-user /app/app.jar app.jar
USER venus-user

EXPOSE 8080

# Ajusta a JVM ao limite de memória do container
ENV JAVA_OPTS="-XX:MaxRAMPercentage=75 -XX:+ExitOnOutOfMemoryError"

ENTRYPOINT ["sh", "-c", "exec java $JAVA_OPTS -jar app.jar"]

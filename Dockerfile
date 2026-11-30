# =============================================================================
# La Taberna de Snorlax - Backend Spring Boot (Dockerfile standalone)
# Contexto de build: raiz del repositorio backend
# =============================================================================

# Etapa 1: compilar con Maven y Java 21
FROM maven:3.9.9-eclipse-temurin-21 AS build
WORKDIR /app

# Copiar primero el pom para cachear dependencias
COPY pom.xml .
RUN mvn dependency:go-offline -DskipTests

# Copiar el resto del codigo y compilar
COPY src ./src
RUN mvn clean package -DskipTests

# Etapa 2: ejecutar solo con Java (imagen mas liviana)
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app

COPY --from=build /app/target/*.jar app.jar

EXPOSE 8080

# Evitar reinicios por falta de RAM en el plan gratuito
ENV JAVA_TOOL_OPTIONS="-Xmx256m -Xms128m"

ENTRYPOINT ["java", "-jar", "app.jar"]

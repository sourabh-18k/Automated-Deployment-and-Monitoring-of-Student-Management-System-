FROM maven:3.10.1-eclipse-temurin-21 AS builder
WORKDIR /workspace

# Build the sms module
COPY . /workspace
WORKDIR /workspace/application/sms
RUN mvn -B -DskipTests package

FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=builder /workspace/application/sms/target/*.jar /app/app.jar
EXPOSE 8080
ENTRYPOINT ["java","-jar","/app/app.jar"]

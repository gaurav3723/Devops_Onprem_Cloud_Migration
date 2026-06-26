# Spring PetClinic Application Inventory

## Application Details
- **Name**: Spring PetClinic
- **Language**: Java
- **Framework**: Spring Boot
- **Build Tool**: Maven
- **Runtime**: JRE 17+
- **Database**: H2 (in-memory) or PostgreSQL

## Build Process
1. Clone repository: `git clone https://github.com/spring-projects/spring-petclinic.git`
2. Build: `mvn clean package -DskipTests`
3. Artifact: `target/spring-petclinic-*.jar`

## Runtime Configuration
- Port: 8080
- Health endpoint: `/actuator/health`
- Profiles: `local`, `prod`
- Environment variables:
  - `SPRING_PROFILES_ACTIVE`
  - `SPRING_DATASOURCE_URL`
  - `SERVER_PORT`

## Containerization
- Base image: `eclipse-temurin:17-jre-jammy`
- Exposed port: 8080
- Non-root user: uid 1000

## Dependencies
- PostgreSQL (runtime database)
- External API calls (optional, mocked in local)

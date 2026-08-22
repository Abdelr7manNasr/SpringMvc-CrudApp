FROM maven:3.8.8-eclipse-temurin-8 AS build

WORKDIR /app

COPY pom.xml .

COPY src ./src

RUN mvn clean package -DskipTests

FROM tomcat:9-jdk8-temurin

RUN rm -rf /usr/local/tomcat/webapps/*

COPY --from=build /app/target/SpringMvcCrudApp.war /usr/local/tomcat/webapps/SpringMvcCrudApp.war

EXPOSE 8080

CMD ["catalina.sh", "run"]
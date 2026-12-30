FROM maven:3.9-eclipse-temurin-17

WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn clean package

CMD ["java", "-cp", "target/hello-world-1.0-SNAPSHOT.jar", "com.bootcamp.HelloWorld"]

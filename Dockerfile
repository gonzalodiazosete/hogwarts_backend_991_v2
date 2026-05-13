# Fase de ejecución
FROM eclipse-temurin:23-jdk-alpine
VOLUME /tmp
# El pipeline de GitHub genera el jar en la carpeta target/
COPY target/*.jar app.jar
ENTRYPOINT ["java","-jar","/app.jar"]

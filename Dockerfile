FROM  maven:3.9.9-eclipse-temurin-17 AS bld
WORKDIR /app

COPY . .
RUN mvn clean install -DskipTests

FROM tomcat:9-jre11

RUN rm -rf /usr/local/tomcat/webapps/* && mv /usr/local/tomcat/webapps.dist/* /usr/local/tomcat/webapps/

COPY --from=bld /app/Amazon-Web/target/Amazon.war /usr/local/tomcat/webapps/
EXPOSE 8080
CMD ["catalina.sh", "run"]

FROM tomcat:9.0-jdk21

COPY AutoFlux-Service-Engine.war /usr/local/tomcat/webapps/

EXPOSE 8080

CMD ["catalina.sh", "run"]

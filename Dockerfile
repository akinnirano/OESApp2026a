FROM tomcat:9.0-jdk21-temurin

# This application is Struts 1 and uses the javax servlet API, which Tomcat 9 provides.
RUN rm -rf /usr/local/tomcat/webapps/ROOT \
    /usr/local/tomcat/webapps/docs \
    /usr/local/tomcat/webapps/examples \
    /usr/local/tomcat/webapps/manager \
    /usr/local/tomcat/webapps/host-manager

COPY . /usr/local/tomcat/webapps/ROOT

EXPOSE 8080
CMD ["catalina.sh", "run"]

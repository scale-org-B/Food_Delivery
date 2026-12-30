
# Use Tomcat 10 with JDK 17 (Eclipse settings targeted Java 17)
FROM tomcat:10.1-jdk17

# Remove default webapps to keep image clean
RUN rm -rf /usr/local/tomcat/webapps/*

# Set working directory for build
WORKDIR /app

# Copy source code
COPY . .

# Compile Java source code
# We need to include the servlet API and other libs in the classpath
RUN mkdir -p build/classes && \
    javac -d build/classes \
    -cp "src/main/webapp/WEB-INF/lib/*:/usr/local/tomcat/lib/servlet-api.jar:/usr/local/tomcat/lib/jsp-api.jar" \
    $(find src/main/java -name "*.java")

# Assemble the WAR file structure
RUN mkdir -p build/war/WEB-INF/classes && \
    mkdir -p build/war/WEB-INF/lib && \
    cp -r build/classes/* build/war/WEB-INF/classes/ && \
    cp -r src/main/webapp/* build/war/ && \
    cp src/main/webapp/WEB-INF/lib/*.jar build/war/WEB-INF/lib/

# Create the WAR file using jar command (available in JDK image)
RUN jar -cvf ROOT.war -C build/war .

# Move the WAR file to Tomcat webapps directory
RUN mv ROOT.war /usr/local/tomcat/webapps/

# Expose port 8080
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]

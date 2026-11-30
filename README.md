# Assignment 5 - Login Web Application

A small JSP-based login demo packaged as a WAR for Apache Tomcat 11.

## Requirements
- JDK 21
- Maven 3.8+
- Apache Tomcat 11

## Build on Jenkins Master
From the project root:
```bash
mvn clean package
```
The generated WAR is:
`target/login-web-app.war`

## Deploy to Tomcat 11
Copy `target/login-web-app.war` to the Tomcat instance's `webapps/` directory.
For example:
```bash
scp target/login-web-app.war ec2-user@YOUR_TOMCAT_EC2_PUBLIC_IP:/tmp/
```
Then on the Tomcat EC2:
```bash
sudo mv /tmp/login-web-app.war /path/to/tomcat/webapps/
```
Open:
`http://YOUR_TOMCAT_EC2_PUBLIC_IP:8080/login-web-app/`

## Demo credentials
- Username: admin
- Password: admin123

## Notes
- This is a learning/demo login page, not production authentication.
- It uses JSP for request handling and does not require you to write a Servlet.
- Tomcat 11 uses Jakarta EE APIs. The app relies on Tomcat's built-in JSP engine.

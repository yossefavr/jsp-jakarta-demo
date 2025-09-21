# JSP + Jakarta Servlet Demo (Tomcat 10+)

Minimal JSP + JDBC demo using **Jakarta Servlet (5.0, Tomcat 10+)**.

## Prereqs
- JDK 17
- Maven 3.8+
- Tomcat 10.x (or newer)
- MySQL 8+

## Setup
1) Create DB (or run `db/demo_db.sql`).
2) Update DB credentials in `src/main/java/com/example/demo/util/DBUtil.java`.
3) Build & deploy:
```bash
mvn clean package
cp target/jsp-jakarta-demo.war $TOMCAT_HOME/webapps/
# open http://localhost:8080/jsp-jakarta-demo/
```

## Notes
- Imports use `jakarta.servlet.*` (required for Tomcat 10+).
- JSTL uses Jakarta artifacts; URIs in JSP remain `http://java.sun.com/jsp/jstl/core` for compatibility.

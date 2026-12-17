# Online Examination System
Needs JDK 17+, Maven, MySQL 8 and Apache Tomcat 10.1.

1. Run `mysql -u root -p < schema.sql`
2. Set environment variables DB_USER and DB_PASS for your MySQL (default root/root), or edit Db.java.
3. Run `mvn clean package`
4. Copy `target/OnlineExam.war` into Tomcat's `webapps` folder and start Tomcat.
5. Open http://localhost:8080/OnlineExam

Admin login: admin@exam.com / admin123 (set ADMIN_PASS before first run to change it).

MVC: Model = Db.java + MySQL, View = JSP files, Controller = servlets.

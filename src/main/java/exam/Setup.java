package exam;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebListener;
import org.mindrot.jbcrypt.BCrypt;

/** Creates the first admin account on startup. */
@WebListener
public class Setup implements ServletContextListener {
  public void contextInitialized(ServletContextEvent e) {
    try {
      if (Db.query("SELECT id FROM users WHERE role='admin'").isEmpty())
        Db.update("INSERT INTO users(name,email,password,role) VALUES('Admin','admin@exam.com',?,'admin')",
            BCrypt.hashpw(Db.env("ADMIN_PASS", "admin123"), BCrypt.gensalt()));
    } catch (Exception x) { throw new IllegalStateException("Database setup failed. Run schema.sql and check DB settings.", x); }
  }
}

package exam;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLIntegrityConstraintViolationException;
import org.mindrot.jbcrypt.BCrypt;

@WebServlet(urlPatterns = {"/login", "/register", "/logout"})
public class AuthServlet extends HttpServlet {
  private void view(String v, HttpServletRequest q, HttpServletResponse r) throws ServletException, IOException {
    q.getRequestDispatcher("/WEB-INF/views/" + v + ".jsp").forward(q, r);
  }
  protected void doGet(HttpServletRequest q, HttpServletResponse r) throws ServletException, IOException {
    if (q.getServletPath().equals("/logout")) { q.getSession().invalidate(); r.sendRedirect("login"); return; }
    view(q.getServletPath().substring(1), q, r);
  }
  protected void doPost(HttpServletRequest q, HttpServletResponse r) throws ServletException, IOException {
    String email = q.getParameter("email").trim().toLowerCase(), pass = q.getParameter("password");
    try {
      if (q.getServletPath().equals("/register")) {
        String name = q.getParameter("name").trim();
        if (name.isEmpty() || pass.length() < 6) { q.setAttribute("error", "Enter your name and a password of 6+ characters."); view("register", q, r); return; }
        Db.update("INSERT INTO users(name,email,password,role) VALUES(?,?,?,'student')", name, email, BCrypt.hashpw(pass, BCrypt.gensalt()));
        q.setAttribute("error", "Account created. Please log in."); view("login", q, r); return;
      }
      var rows = Db.query("SELECT * FROM users WHERE email=?", email);
      if (rows.isEmpty() || !BCrypt.checkpw(pass, (String) rows.get(0).get("password"))) {
        q.setAttribute("error", "Wrong email or password."); view("login", q, r); return;
      }
      var u = rows.get(0);
      q.changeSessionId();
      HttpSession s = q.getSession();
      s.setAttribute("uid", u.get("id")); s.setAttribute("name", u.get("name")); s.setAttribute("role", u.get("role"));
      r.sendRedirect("admin".equals(u.get("role")) ? "admin" : "student");
    } catch (SQLIntegrityConstraintViolationException x) {
      q.setAttribute("error", "That email is already registered."); view("register", q, r);
    } catch (Exception x) { throw new ServletException(x); }
  }
}

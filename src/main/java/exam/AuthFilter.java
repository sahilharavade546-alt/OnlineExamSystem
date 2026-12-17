package exam;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.UUID;

/** Session management: role checks and CSRF protection. */
@WebFilter("/*")
public class AuthFilter extends HttpFilter {
  protected void doFilter(HttpServletRequest q, HttpServletResponse r, FilterChain chain) throws IOException, ServletException {
    q.setCharacterEncoding("UTF-8");
    r.setHeader("Cache-Control", "no-store");
    HttpSession s = q.getSession();
    if (s.getAttribute("csrf") == null) s.setAttribute("csrf", UUID.randomUUID().toString());
    if (q.getMethod().equals("POST") && !s.getAttribute("csrf").equals(q.getParameter("csrf"))) { r.sendError(403); return; }
    String path = q.getRequestURI().substring(q.getContextPath().length());
    Object role = s.getAttribute("role");
    if ((path.startsWith("/admin") && !"admin".equals(role)) || (path.startsWith("/student") && !"student".equals(role))) {
      r.sendRedirect(q.getContextPath() + "/login"); return;
    }
    chain.doFilter(q, r);
  }
}

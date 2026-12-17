package exam;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.*;

@WebServlet(urlPatterns = {"/student", "/student/exam"})
public class StudentServlet extends HttpServlet {
  private void view(String v, HttpServletRequest q, HttpServletResponse r) throws ServletException, IOException {
    q.getRequestDispatcher("/WEB-INF/views/" + v + ".jsp").forward(q, r);
  }
  protected void doGet(HttpServletRequest q, HttpServletResponse r) throws ServletException, IOException {
    try {
      if (q.getServletPath().equals("/student/exam")) {
        var list = Db.query("SELECT id,text,a,b,c,d FROM questions ORDER BY id");
        q.getSession().setAttribute("examIds", list.stream().map(m -> m.get("id")).toList());
        q.setAttribute("questions", list); view("exam", q, r);
      } else {
        q.setAttribute("results", Db.query("SELECT score,total,taken_at FROM results WHERE user_id=? ORDER BY id DESC", q.getSession().getAttribute("uid")));
        view("student", q, r);
      }
    } catch (Exception x) { throw new ServletException(x); }
  }
  protected void doPost(HttpServletRequest q, HttpServletResponse r) throws ServletException, IOException {
    HttpSession s = q.getSession();
    List<?> ids = (List<?>) s.getAttribute("examIds");
    s.removeAttribute("examIds");  // blocks double submission
    if (ids == null) { r.sendRedirect(q.getContextPath() + "/student"); return; }
    try {
      List<Map<String,Object>> review = new ArrayList<>();
      int score = 0;
      for (Object id : ids) {
        var rows = Db.query("SELECT * FROM questions WHERE id=?", id);
        if (rows.isEmpty()) continue;
        var row = rows.get(0);
        String chosen = q.getParameter("q" + id);
        row.put("chosen", chosen);
        if (row.get("answer").equals(chosen)) score++;
        review.add(row);
      }
      Db.update("INSERT INTO results(user_id,score,total) VALUES(?,?,?)", s.getAttribute("uid"), score, review.size());
      q.setAttribute("score", score); q.setAttribute("review", review); view("result", q, r);
    } catch (Exception x) { throw new ServletException(x); }
  }
}

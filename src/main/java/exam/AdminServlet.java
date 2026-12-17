package exam;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
  protected void doGet(HttpServletRequest q, HttpServletResponse r) throws ServletException, IOException {
    try {
      String edit = q.getParameter("edit");
      if (edit != null) {
        var rows = Db.query("SELECT * FROM questions WHERE id=?", Integer.parseInt(edit));
        if (!rows.isEmpty()) q.setAttribute("e", rows.get(0));
      }
      q.setAttribute("questions", Db.query("SELECT * FROM questions ORDER BY id"));
      q.setAttribute("results", Db.query("SELECT u.name,u.email,r.score,r.total,r.taken_at FROM results r JOIN users u ON u.id=r.user_id ORDER BY r.id DESC"));
    } catch (Exception x) { throw new ServletException(x); }
    q.getRequestDispatcher("/WEB-INF/views/admin.jsp").forward(q, r);
  }
  protected void doPost(HttpServletRequest q, HttpServletResponse r) throws ServletException, IOException {
    try {
      String id = q.getParameter("id");
      if ("delete".equals(q.getParameter("action"))) Db.update("DELETE FROM questions WHERE id=?", Integer.parseInt(id));
      else {
        Object[] v = {q.getParameter("text"), q.getParameter("a"), q.getParameter("b"), q.getParameter("c"), q.getParameter("d"), q.getParameter("answer")};
        if (id == null || id.isEmpty()) Db.update("INSERT INTO questions(text,a,b,c,d,answer) VALUES(?,?,?,?,?,?)", v);
        else Db.update("UPDATE questions SET text=?,a=?,b=?,c=?,d=?,answer=? WHERE id=?", v[0], v[1], v[2], v[3], v[4], v[5], Integer.parseInt(id));
      }
    } catch (Exception x) { throw new ServletException(x); }
    r.sendRedirect("admin");
  }
}

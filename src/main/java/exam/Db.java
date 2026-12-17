package exam;
import java.sql.*;
import java.util.*;

/** Model layer: all database access goes through here (JDBC). */
public class Db {
  static String env(String k, String d) { return System.getenv().getOrDefault(k, d); }
  static Connection open() throws SQLException {
    try { Class.forName("com.mysql.cj.jdbc.Driver"); } catch (ClassNotFoundException e) { throw new SQLException(e); }
    return DriverManager.getConnection(env("DB_URL", "jdbc:mysql://localhost:3306/online_exam"),
        env("DB_USER", "root"), env("DB_PASS", "root"));
  }
  static PreparedStatement prep(Connection c, String sql, Object... p) throws SQLException {
    PreparedStatement s = c.prepareStatement(sql);
    for (int i = 0; i < p.length; i++) s.setObject(i + 1, p[i]);
    return s;
  }
  public static List<Map<String,Object>> query(String sql, Object... p) throws SQLException {
    try (Connection c = open(); PreparedStatement s = prep(c, sql, p); ResultSet r = s.executeQuery()) {
      List<Map<String,Object>> rows = new ArrayList<>();
      ResultSetMetaData m = r.getMetaData();
      while (r.next()) {
        Map<String,Object> row = new HashMap<>();
        for (int i = 1; i <= m.getColumnCount(); i++) row.put(m.getColumnLabel(i), r.getObject(i));
        rows.add(row);
      }
      return rows;
    }
  }
  public static int update(String sql, Object... p) throws SQLException {
    try (Connection c = open(); PreparedStatement s = prep(c, sql, p)) { return s.executeUpdate(); }
  }
}

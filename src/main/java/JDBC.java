import java.sql.*;

public class JDBC {

    static void main() {
        String url = System.getenv("MYSQL_URL");
        String user = System.getenv("MYSQL_USERNAME");
        String password = System.getenv("MYSQL_PASSWORD");

        String sql = "SELECT * FROM pet";

        try (Connection conn = DriverManager.getConnection(url, user, password);
            PreparedStatement pstmt = conn.prepareStatement(sql)) {

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    IO.println("ID: " + rs.getInt(1)
                            + " | NAME: " + rs.getString(2)
                            + " | SPECIES: " + rs.getString(3)
                            + " | OWNER ID: " + rs.getString(4));
                }
            }

        } catch (SQLException e) {
            IO.println("SQLException caught: " + e.getMessage());
        }
    }
}

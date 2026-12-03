import java.sql.*;
import java.util.ArrayList;
import java.util.List;


public class JDBC {

    record PetRecord(Integer petId, String name, String species, Integer ownerId) {}

    // Task 7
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

        IO.println();

        List<PetRecord> pets = findPetsByName("Bob");
        pets.forEach(IO::println);
    }

    // Task 8
    private static List<PetRecord> findPetsByName(String name) {
        List<PetRecord> pets = new ArrayList<>();

        String url = System.getenv("MYSQL_URL");
        String user = System.getenv("MYSQL_USERNAME");
        String password = System.getenv("MYSQL_PASSWORD");

        String sql = "SELECT * FROM pet WHERE pet_name = ?";

        try (Connection conn = DriverManager.getConnection(url, user, password);
            PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, name);

            try (ResultSet rs = pstmt.executeQuery()) {
                while (rs.next()) {
                    PetRecord pet = new PetRecord(rs.getInt(1), rs.getString(2), rs.getString(3), rs.getObject(4, Integer.class));
                    pets.add(pet);
                }
            }
        } catch (SQLException e) {
            IO.println("SQLException caught: " + e.getMessage());
        }
        return pets;
    }
}

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class JdbcPetLister {
    private static final String URL = "jdbc:mysql://localhost:3306/vetclinic";
    private static final String USER = System.getenv("DB_USER");
    private static final String PASSWORD = System.getenv("DB_PASSWORD");

    public static void main(String[] args) {
        String sql = "SELECT * FROM pet";

        try (Connection connection =
                     DriverManager.getConnection(URL, USER, PASSWORD);
             PreparedStatement statement =
                     connection.prepareStatement(sql);
             ResultSet resultSet = statement.executeQuery()) {

            while (resultSet.next()) {
                int id = resultSet.getInt("pet_id");
                String name = resultSet.getString("name");
                String species = resultSet.getString("species");
                int ownerId = resultSet.getInt("owner_id");
                System.out.println(id + " | " + name + " | " + species + " | " + ownerId);
            }

        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
        System.out.println("\nSearching for Sigrid:");
        findPetsByName("Sigrid");

       System.out.println("\nTesting SQL injection:");
        findPetsByName(" ' OR '1'='1");
    }

    public static void findPetsByName(String name) {

        String sql = "SELECT * FROM pet WHERE name = ?";

        try (Connection connection =
                     DriverManager.getConnection(URL, USER, PASSWORD);
             PreparedStatement statement =
                     connection.prepareStatement(sql)) {

            statement.setString(1, name);

            try (ResultSet resultSet = statement.executeQuery()) {

                while (resultSet.next()) {
                    int id = resultSet.getInt("pet_id");
                    String petName = resultSet.getString("name");
                    String species = resultSet.getString("species");
                    int ownerId = resultSet.getInt("owner_id");

                    System.out.println(id + " | " + petName + " | "
                            + species + " | " + ownerId);
                }
            }

        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
    }
   }


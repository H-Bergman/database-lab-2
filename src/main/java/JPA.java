import jakarta.persistence.*;

import java.sql.*;
import java.util.List;

public class JPA {

    static void main() {

        PersistenceConfiguration pConf = new PersistenceConfiguration("mysql")
                .managedClass(Pet.class)
                .property("jakarta.persistence.jdbc.url", System.getenv("MYSQL_URL"))
                .property("jakarta.persistence.jdbc.user", System.getenv("MYSQL_USERNAME"))
                .property("jakarta.persistence.jdbc.password", System.getenv("MYSQL_PASSWORD"))
                .property("hibernate.show_sql", "true")
                .property("hibernate.format_sql", "true");

        try (EntityManagerFactory emf = Persistence.createEntityManagerFactory(pConf)) {
            var pets = findAllPets(emf);
            pets.forEach(System.out::println);
        }
    }

    private static List<Pet> findAllPets(EntityManagerFactory emf) {
        try (EntityManager em = emf.createEntityManager()) {
            return em.createQuery("select p from Pet p", Pet.class).getResultList();
        }
    }
}

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import java.util.Map;
import java.util.List;

public class JpaPetLister {

    public static void main(String[] args) {
        Map<String, String> properties = Map.of(
                "jakarta.persistence.jdbc.user",
                System.getenv("DB_USER"),
                "jakarta.persistence.jdbc.password",
                System.getenv("DB_PASSWORD")
        );

        try (EntityManagerFactory emf =
                     Persistence.createEntityManagerFactory(
                             "vetclinic", properties);
             EntityManager em = emf.createEntityManager()) {

            List<Pet> pets = em.createQuery(
                    "SELECT p FROM Pet p", Pet.class
            ).getResultList();

            for (Pet pet : pets) {
                System.out.println(pet.getId() + " | "
                        + pet.getName() + " | "
                        + pet.getSpecies() + " | "
                        + pet.getOwnerId());
            }
        }
    }
}
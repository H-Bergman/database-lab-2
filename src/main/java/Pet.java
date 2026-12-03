import jakarta.persistence.*;

@Entity
@Table(name = "pet")
public class Pet {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "pet_id")
    private int id;

    @Column(name = "pet_name")
    private String name;

    @Column
    private String species;

    @Column(name = "owner_id")
    private Integer ownerId;

    public Pet() {}

    public Pet(String name, String species, Integer ownerId) {
        this.name = name;
        this.species = species;
        this.ownerId = ownerId;
    }

    @Override
    public String toString() {
        return "ID: " + id
                + " | NAME: " + name
                + " | SPECIES: " + species
                + " | OWNER ID: " + ownerId;

    }
}

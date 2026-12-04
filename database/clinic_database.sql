-- 2

DROP DATABASE IF EXISTS vetclinic;
CREATE DATABASE vetclinic;
USE vetclinic;

DROP TABLE IF EXISTS visit;
DROP TABLE IF EXISTS pet;
DROP TABLE IF EXISTS owner;

CREATE TABLE owner (
    owner_id smallint PRIMARY KEY AUTO_INCREMENT,
    owner_name VARCHAR(255),
    owner_phone VARCHAR(15)
);
CREATE TABLE pet (
    pet_id smallint PRIMARY KEY AUTO_INCREMENT,
    pet_name VARCHAR(255),
    species VARCHAR(255),
    owner_id smallint,
    CONSTRAINT fk_owner FOREIGN KEY (owner_id) REFERENCES owner(owner_id)
);
CREATE TABLE visit (
    visit_id smallint PRIMARY KEY AUTO_INCREMENT,
    visit_date DATE,
    diagnosis VARCHAR(255),
    fee smallint,
    pet_id smallint,
    CONSTRAINT fk_pet FOREIGN KEY (pet_id) REFERENCES pet(pet_id)
);


-- 3
INSERT INTO owner (owner_name, owner_phone)
VALUES
    ('Anna Berg', '070-111 11 11'),
    ('Erik Holm', '070-222 22 22'),
    ('Sara Lind', '070-333 33 33'),
    ('Hannes Bergman', '070-444 44 44');

INSERT INTO pet (pet_name, species, owner_id)
SELECT v.pet_name, v.species, o.owner_id
FROM (VALUES
          ROW ('Rex', 'Hund', 'Anna Berg'),
          ROW ('Misse', 'Katt', 'Anna Berg'),
          ROW ('Bella', 'Hund', 'Erik Holm'),
          ROW ('Pelle', 'Kanin', 'Sara Lind'),
          ROW ('Bob', 'Katt', 'Hannes Bergman')
      ) AS v(pet_name, species, owner_name)
JOIN owner o ON o.owner_name = v.owner_name;

INSERT INTO visit (visit_date, diagnosis, fee, pet_id)
SELECT v.visit_date, v.diagnosis, v.fee, p.pet_id
FROM (VALUES
          ROW ('2026-01-10', 'Vaccination', 450, 'Rex'),
          ROW ('2026-03-02', 'Klokklippning', 150, 'Rex'),
          ROW ('2026-02-14', 'Öroninflammation', 600, 'Misse'),
          ROW ('2026-01-20', 'Hälta', 800, 'Bella'),
          ROW ('2026-04-05', 'Kontroll', 300, 'Bella'),
          ROW ('2026-02-28', 'Tandkontroll', 350, 'Pelle')
      ) AS v(visit_date, diagnosis, fee, pet_name)
JOIN pet p ON p.pet_name = v.pet_name;

SELECT COUNT(*) FROM owner;
SELECT COUNT(*) FROM pet;
SELECT COUNT(*) FROM visit;
-- For output ↑, see inlamning_2.md

-- 4
ALTER TABLE pet
MODIFY COLUMN pet_name VARCHAR(255) NOT NULL;

ALTER TABLE owner
ADD CONSTRAINT unique_owner_phone UNIQUE (owner_phone);

ALTER TABLE visit
ADD CONSTRAINT check_fee_not_negative CHECK (fee >= 0);

-- 5
INSERT INTO visit (visit_date, diagnosis, fee, pet_id) VALUES ('2026-09-12', 'Test', -5, 5);
-- Error message: [HY000][3819] Check constraint 'check_fee_not_negative' is violated.

INSERT INTO pet (pet_name, species, owner_id) VALUES ('Åke', 'Hund', 0);
-- Error message: [23000][1452] Cannot add or update a child row: a foreign key constraint fails (`vetclinic`.`pet`, CONSTRAINT `fk_owner` FOREIGN KEY (`owner_id`) REFERENCES `owner` (`owner_id`))

-- 6
START TRANSACTION;

INSERT INTO owner (owner_name, owner_phone) VALUES ('Bosse', '070-555 55 55');
UPDATE pet SET owner_id = LAST_INSERT_ID() WHERE pet_id = 2;

COMMIT;


-- 9
CREATE TABLE species (
    species_id smallint PRIMARY KEY AUTO_INCREMENT,
    species_name VARCHAR(255) NOT NULL UNIQUE
);

INSERT INTO species (species_name) SELECT DISTINCT species FROM pet;

ALTER TABLE pet
ADD species_id smallint,
ADD CONSTRAINT fk_species FOREIGN KEY (species_id) REFERENCES species(species_id);

UPDATE pet
JOIN species ON pet.species = species.species_name
SET pet.species_id = species.species_id;

SELECT * FROM pet WHERE species_id IS NULL;

ALTER TABLE pet
DROP COLUMN species;
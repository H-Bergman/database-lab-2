## Part A

### 1.
    One repeat is the phone number. The phonenumber is stored on 
    each visit, so if the same person visist more then once, the 
    phonenumber is stored anew each time. This leads to the problem 
    that if a persons phonenumber is ever changed, it would required 
    that each row for that person to be updated. Incase one of the 
    rows are missed, that would lead to 2 different numbers being 
    stored without knowing which one is the correct number.

### 2.
    SHOW TABLES:
    +---------------------+
    | Tables_in_vetclinic |
    +---------------------+
    | owner               |
    | pet                 |
    | visit               |
    +---------------------+

    DESC owner:
    +-------------+--------------+------+-----+---------+----------------+
    | Field       | Type         | Null | Key | Default | Extra          |
    +-------------+--------------+------+-----+---------+----------------+
    | owner_id    | smallint     | NO   | PRI | NULL    | auto_increment |
    | owner_name  | varchar(255) | YES  |     | NULL    |                |
    | owner_phone | varchar(15)  | YES  |     | NULL    |                |
    +-------------+--------------+------+-----+---------+----------------+

    DESC pet:
    +----------+--------------+------+-----+---------+----------------+
    | Field    | Type         | Null | Key | Default | Extra          |
    +----------+--------------+------+-----+---------+----------------+
    | pet_id   | smallint     | NO   | PRI | NULL    | auto_increment |
    | pet_name | varchar(255) | YES  |     | NULL    |                |
    | species  | varchar(255) | YES  |     | NULL    |                |
    | owner_id | smallint     | YES  | MUL | NULL    |                |
    +----------+--------------+------+-----+---------+----------------+

    DESC visit:
    +------------+--------------+------+-----+---------+----------------+
    | Field      | Type         | Null | Key | Default | Extra          |
    +------------+--------------+------+-----+---------+----------------+
    | visit_id   | smallint     | NO   | PRI | NULL    | auto_increment |
    | visit_date | date         | YES  |     | NULL    |                |
    | diagnosis  | varchar(255) | YES  |     | NULL    |                |
    | fee        | smallint     | YES  |     | NULL    |                |
    | pet_id     | smallint     | YES  | MUL | NULL    |                |
    +------------+--------------+------+-----+---------+----------------+

### 3.
    SELECT COUNT(*) FROM owner;
    +----------+
    | COUNT(*) |
    +----------+
    |        4 |
    +----------+

    SELECT COUNT(*) FROM pet;
    +----------+
    | COUNT(*) |
    +----------+
    |        5 |
    +----------+

    SELECT COUNT(*) FROM visit;
    +----------+
    | COUNT(*) |
    +----------+
    |        6 |
    +----------+
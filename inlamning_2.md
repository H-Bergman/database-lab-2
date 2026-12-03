## Part A

### 1.
    One repetition is the phone number. The phone number is stored on 
    each visit, so if the same person visits more than once, the 
    phone number is stored again each time. This leads to the problem 
    that if a person's phone number is ever changed, it would require 
    that each row for that person to be updated. In case one of the 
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

### 7.
    JDBC SQL:
    SELECT * FROM pet

    JPA SQL: 
    select
        p1_0.pet_id,
        p1_0.pet_name,
        p1_0.owner_id,
        p1_0.species 
    from
        pet p1_0

    The difference between them is that JDBC uses SELECT * whilst Hibernate/JPA 
    lists each column and gives the table an alias, in this case the alias is p1_0.
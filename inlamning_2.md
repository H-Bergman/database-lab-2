## Part A:

### 1.
    One repetition is the phone number. The phone number is stored on 
    each visit, so if the same person visits more than once, the 
    phone number is stored again each time. This leads to the problem 
    that if a person's phone number is ever changed, it would require 
    that each row for that person is updated. In case one of the rows 
    is missed, that would lead to 2 different numbers being stored 
    without knowing which one is the correct number.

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

## Part C:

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

## Part D

### 9.
    Doing this prevents an update anomaly from occurring. This is similar to what I 
    talked about in part A task 1 where if you change a value that is stored in 
    multiple places you have to make sure to update it wherever it is stored to 
    keep the data consistent otherwise you would get an update anomaly.

### 10.
    Instances where one might not want to normalize would be when the database 
    handles large amounts of data, or when the stored data needs to stay accurate 
    to when the transaction happened. One example of choosing not to normalize 
    would be orders from a store. If someone purchases something for one 
    price (e.g. during a sale) and then wants to return said item, if there had 
    been any pricing changes made after the item was sold and the product had
    been normalized the amount that was returned might end up as more or less 
    than what was originally paid.

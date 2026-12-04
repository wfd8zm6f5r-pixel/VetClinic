# Inlämningsuppgift 2

## Del A - Normalization

### 1. Data redundancy
Anna Berg's name and phone number are repeated in multiple rows. 
If her phone number changes and only one row is updated, the database will contain different phone numbers for the same owner.
This is called an update anomaly.

### 2. Database creation
The vetclinic database was created with three normalized tables:
owner, pet and visit.
Each table has an auto increment primary key. 
Foreign key connect pets to owners and visits to pets.

### 3. Insert data
All original data was inserted without duplication. 
I also added myself and my pet, Sigrid. 
The SELECT COUNT(*) results were:
- owner: 4 rows
- pet: 5 rows
- visit: 6 rows

All SQL queries are included in the SQL file.

## Del B - Data integrity

### 4. Constraints
- NOT NULL on pet.name.
- UNIQUE on owner.phone.
- CHECK on visit. fee to prevent negative fees.

### 5. Testing constraints
#### Foreign key constraint
Attempted to insert a pet with a non-existing owner id (999)
Error message:
`[23000] [1452]` cannot add or update a child row:
a foreign key constraint fails.

The database rejected the insertion because the reference deos not exist.

### CHECK constraint
Attempted to insert a visit with a negative fee (-100)
Error message:
`[HY000] [3819]` check constraint
'check_visit_fee' is violated.

The database rejected the insertion because the fee must be greater than or equal to zero.

Both constraints worked as expected.

### 6. Transaction

A transaction was used to insert a new owner, Johan Nilsson, and transfer Rex to the new owner.
LAST_INSERT_ID() was used to retrieve the ID of the newly inserted owner.
The transaction wsa completed using COMMIT.
The result was verified using a SELECT query with a JOIN between the pet and owner tables.

## Del C - Java and Database

### 7. Listing pets using JDBC

The JdbcPetLister class connects to the MySQL database and retrieves all pets using the following SQL query:
`SELECT * FROM pet;`
The implementation uses PreparedStatement and try-with-resources to manage database resources.
The database username and password are read from environment variables instead of being hardcoded.
The program successfully retrieved all five pets and displayed their ID, name, species and owner ID.

### Listing pets using JPA/Hibernate

The JpaPetLister class uses the pet entity to retrieve all pets from the database.
The JPQL query is:
`SELECT p FROM Pet p`

Hibernate generated the following SQL query:
`Select 
p1_0.pet_id,
p1_0.name,
p1_0.owner_id,
p1_0.species
from pet p1_0`

### Comparison between JPA and JDBC

With JDBC, the SQL query is written manually and the results are retrieved using a ResultSet.
With JPA, Hibernate generates the SQL query automatically and maps the results to pet objects.
Hibernate selects the mapped columns explicitly and uses table alias instead of SELECT*.

Both implementations successfully retrieved same five pets.

### 8. Finding pets by name using JDBC

The findPetsByName(String name) method searches for pets using the following SQL query:
`SELECT * FROM pet WHERE name = ?;`

The method uses PreparedStatement and setString() instead of string concatenation to prevent SQL injectio.
Try-with-resources is used to automatically close database resources.

The method was tested by searching for Sigrid, which returned the correct pet. An SQL injection attempt was also tested and returned no results because the input was treated as a parameter rather than SQL code.
Both tests worked as expected.
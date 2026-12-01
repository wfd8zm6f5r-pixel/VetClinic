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
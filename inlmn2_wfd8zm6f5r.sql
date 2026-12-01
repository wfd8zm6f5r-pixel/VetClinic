-- Del A - Normalization
-- 2. Create the database

drop database if exists vetclinic;
create database vetclinic;
use vetclinic;

create table owner (
    owner_id int auto_increment primary key,
    name varchar(100),
    phone varchar(20)
);

create table pet (
    pet_id int auto_increment primary key,
    name varchar(100),
    species varchar(50),
    owner_id int,
    foreign key (owner_id) references owner(owner_id)
);

create table visit (
    visit_id int auto_increment primary key,
    pet_id int,
    visit_date date,
    diagnosis varchar(255),
    fee decimal(10, 2),
    foreign key (pet_id) references pet(pet_id)
);

show tables;

-- 3. insert data

insert into owner (name, phone)
values
    ('Anna Berg', '070-111 11 11'),
    ('Erik Holm', '070-222 22 22'),
    ('Sara Lind', '070-333 33 33'),
    ('Yusur Abdulwahab', '070-444 44 44');

select *
from owner;

insert into pet (name, species, owner_id)
values
    ('Rex', 'Hund', 1),
    ('Misse', 'Katt', 1),
    ('Bella', 'Hund', 2),
    ('Pelle', 'Kanin', 3),
    ('Sigrid', 'Katt', 4);

select *
from pet;

insert into visit (pet_id, visit_date, diagnosis, fee)
values
    (1, '2026-01-10', 'Vaccination', 450),
    (1, '2026-03-02', 'Kloklippning', 150),
    (2, '2026-02-14', 'Öroninflammation', 600),
    (3, '2026-01-20', 'Hälta', 800),
    (3, '2026-04-05', 'Kontroll', 300),
    (4, '2026-02-28', 'Tandkontroll', 350);

select *
from visit;

select count(*) from owner;

select count(*) from pet;

select count(*) from visit;

-- Del B - Data protection
-- 4. Add constraints

alter table pet
modify column name varchar(100) NOT NULL;

describe pet;

alter table owner
add constraint unique_owner_phone unique (phone);

describe owner;

alter table visit
add constraint check_visit_fee check (fee >= 0);

show create table visit;

-- 5. Test connections
-- Test foreign key constraint

Insert into pet (name, species, owner_id)
values ('TestPet', 'Hund', 999);

-- Test check constraint

Insert into visit (pet_id, visit_date, diagnosis, fee)
values (1, '2026-05-01', 'Test', -100);

-- 6. Transaction

Start transaction;
insert into owner (name, phone)
values ('Johan Nilsson', '070-555 55 55');

set @new_owner_id = last_insert_id();

update pet
set owner_id = @new_owner_id
where pet_id = 1;

commit;

select pet.name as pet_name,
       owner.name as owner_name
from pet
join owner on pet.owner_id = owner.owner_id
where pet.pet_id = 1;
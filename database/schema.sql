create table roles (
    role_id serial primary key,
    role_name varchar(50) not null unique
);

create table species (
    species_id serial primary key,
    common_name varchar(100) not null,
    scientific_name varchar(150) not null unique,
    conservation_status varchar(50) not null
);

create table protected_areas (
    area_id serial primary key,
    area_name varchar(100) not null,
    location varchar(100) not null,
    area_type varchar(50)
);

create table users (
    user_id serial primary key,
    username varchar(50) not null unique,
    password varchar(255) not null,
    full_name varchar(100) not null,
    email varchar(100) unique,
    role_id integer not null references roles(role_id)
);

create table rangers (
    ranger_id serial primary key,
    user_id integer not null unique references users(user_id),
    area_id integer not null references protected_areas(area_id),
    phone varchar(20)
);

create table animals (
    animal_id serial primary key,
    species_id integer not null references species(species_id),
    gender varchar(10),
    date_of_birth date,
    health_status varchar(50)
);

create table observations (
    observation_id serial primary key,
    animal_id integer not null references animals(animal_id),
    ranger_id integer not null references rangers(ranger_id),
    area_id integer not null references protected_areas(area_id),
    observation_date date not null,
    behavior_notes text,
    health_condition varchar(100)
);

create table observation_log (
    log_id serial primary key,
    observation_id integer,
    action_type varchar(50),
    action_date timestamp
);

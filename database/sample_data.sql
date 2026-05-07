insert into roles (role_id, role_name) values
(1, 'Admin'),
(2, 'Ranger'),
(3, 'Researcher');

insert into species (species_id, common_name, scientific_name, conservation_status) values
(1, 'Karpas Wild Donkey', 'Equus asinus', 'Endemic'),
(2, 'Green Turtle', 'Chelonia mydas', 'Protected'),
(3, 'Long-eared Hedgehog', 'Hemiechinus auritus', 'Endangered'),
(4, 'Snow Leopard', 'Panthera uncia', 'Vulnerable');

insert into protected_areas (area_id, area_name, location, area_type) values
(1, 'Karpaz zone', 'Eastern Region', 'Wildlife Reserve'),
(2, 'Magusa Park', 'Northern Region', 'National Park'),
(3, 'Mountain Safe Zone', 'Western Region', 'Protected Zone');

insert into users (user_id, username, password, full_name, email, role_id) values
(1, 'alanad', 'alanad123', 'Ahmad Alanad', 'alanad@wildlife.org', 1),
(2, 'abdullah', 'abdullah123', 'Abdullah Alsawadi', 'abdul@wildlife.org', 2),
(3, 'Imane', 'Imane123', 'Imane Ennassiri', 'iman@wildlife.org', 2),
(4, 'Berqane', 'Berqane123', 'Berqane/Researcher', 'berqane@wildlife.org', 3);

insert into rangers (ranger_id, user_id, area_id, phone) values
(1, 2, 1, '0551112233'),
(2, 3, 2, '0554445566');

insert into animals (animal_id, species_id, gender, date_of_birth, health_status) values
(1, 1, 'Male', '2016-04-12', 'Healthy'),
(2, 1, 'Female', '2018-08-20', 'Injured'),
(3, 2, 'Female', '2019-02-15', 'Healthy'),
(4, 3, 'Male', '2020-11-05', 'Healthy'),
(5, 4, 'Female', '2017-06-30', 'Under Observation');

insert into observations (
    observation_id,
    animal_id,
    ranger_id,
    area_id,
    observation_date,
    behavior_notes,
    health_condition
) values
(1, 1, 1, 1, '2026-04-01', 'Moving slowly, possible leg injury', 'Injured'),
(2, 2, 1, 1, '2026-04-03', 'Seen near mountain rocks', 'Healthy'),
(3, 3, 2, 2, '2026-04-05', 'Observed near water source', 'Healthy'),
(4, 4, 2, 2, '2026-04-07', 'Eating calmly', 'Healthy'),
(5, 5, 1, 3, '2026-04-10', 'Active hunting behavior observed', 'Under Observation');

create or replace function log_observation_insert()
returns trigger as $$
begin
    insert into observation_log (observation_id, action_type, action_date)
    values (new.observation_id, 'INSERT', now());
    return new;
end;
$$ language plpgsql;

create trigger after_observation_insert
after insert on observations
for each row
execute function log_observation_insert();

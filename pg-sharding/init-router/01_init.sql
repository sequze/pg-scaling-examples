CREATE EXTENSION IF NOT EXISTS postgres_fdw;

CREATE SERVER shard1_srv
FOREIGN DATA WRAPPER postgres_fdw
OPTIONS (host 'shard1', port '5432', dbname 'shard1_db');

CREATE SERVER shard2_srv
FOREIGN DATA WRAPPER postgres_fdw
OPTIONS (host 'shard2', port '5432', dbname 'shard2_db');

CREATE USER MAPPING FOR CURRENT_USER
SERVER shard1_srv
OPTIONS (user 'postgres', password 'postgres');

CREATE USER MAPPING FOR CURRENT_USER
SERVER shard2_srv
OPTIONS (user 'postgres', password 'postgres');

CREATE FOREIGN TABLE like_shard1_ft (
    id INTEGER,
    user_id INTEGER,
    track_id INTEGER,
    created_at TIMESTAMP,
    reaction_type VARCHAR(16)
)
SERVER shard1_srv
OPTIONS (table_name 'like_shard');

CREATE FOREIGN TABLE like_shard2_ft (
    id INTEGER,
    user_id INTEGER,
    track_id INTEGER,
    created_at TIMESTAMP,
    reaction_type VARCHAR(16)
)
SERVER shard2_srv
OPTIONS (table_name 'like_shard');

CREATE VIEW like_all AS
SELECT * FROM like_shard1_ft
UNION ALL
SELECT * FROM like_shard2_ft;
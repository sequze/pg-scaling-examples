CREATE TABLE like_hash (
    id INTEGER NOT NULL,
    user_id INTEGER NOT NULL REFERENCES "user"(id),
    track_id INTEGER REFERENCES track(id),
    created_at TIMESTAMP,
    reaction_type VARCHAR(16) NOT NULL DEFAULT 'like',
    PRIMARY KEY (id, user_id)
) PARTITION BY HASH (user_id);


CREATE TABLE like_hash_p0
    PARTITION OF like_hash
    FOR VALUES WITH (MODULUS 4, REMAINDER 0);

CREATE TABLE like_hash_p1
    PARTITION OF like_hash
    FOR VALUES WITH (MODULUS 4, REMAINDER 1);

CREATE TABLE like_hash_p2
    PARTITION OF like_hash
    FOR VALUES WITH (MODULUS 4, REMAINDER 2);

CREATE TABLE like_hash_p3
    PARTITION OF like_hash
    FOR VALUES WITH (MODULUS 4, REMAINDER 3);

INSERT INTO like_hash (id, user_id, track_id, created_at, reaction_type)
SELECT id, user_id, track_id, created_at, reaction_type
FROM "like";

EXPLAIN (ANALYZE, VERBOSE, BUFFERS)
SELECT *
FROM like_hash
WHERE user_id = 123;
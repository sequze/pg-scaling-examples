CREATE TABLE like_shard (
    id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL,
    track_id INTEGER NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    reaction_type VARCHAR(16) NOT NULL DEFAULT 'like'
);

CREATE INDEX idx_like_shard_user_id ON like_shard(user_id);

INSERT INTO like_shard (id, user_id, track_id, created_at, reaction_type) VALUES
(1, 10, 1001, '2025-01-10 10:00:00', 'like'),
(2, 15, 1002, '2025-01-11 11:00:00', 'like'),
(3, 20, 1003, '2025-01-12 12:00:00', 'dislike'),
(4, 25, 1004, '2025-01-13 13:00:00', 'like'),
(5, 30, 1005, '2025-01-14 14:00:00', 'like'),
(6, 35, 1006, '2025-01-15 15:00:00', 'like'),
(7, 40, 1007, '2025-01-16 16:00:00', 'dislike'),
(8, 45, 1008, '2025-01-17 17:00:00', 'like'),
(9, 50, 1009, '2025-01-18 18:00:00', 'like'),
(10, 55, 1010, '2025-01-19 19:00:00', 'like');
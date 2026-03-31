CREATE TABLE like_shard (
    id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL,
    track_id INTEGER NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT NOW(),
    reaction_type VARCHAR(16) NOT NULL DEFAULT 'like'
);

CREATE INDEX idx_like_shard_user_id ON like_shard(user_id);

INSERT INTO like_shard (id, user_id, track_id, created_at, reaction_type) VALUES
(11, 110, 1011, '2025-01-20 10:00:00', 'like'),
(12, 115, 1012, '2025-01-21 11:00:00', 'like'),
(13, 120, 1013, '2025-01-22 12:00:00', 'dislike'),
(14, 125, 1014, '2025-01-23 13:00:00', 'like'),
(15, 130, 1015, '2025-01-24 14:00:00', 'like'),
(16, 135, 1016, '2025-01-25 15:00:00', 'like'),
(17, 140, 1017, '2025-01-26 16:00:00', 'dislike'),
(18, 145, 1018, '2025-01-27 17:00:00', 'like'),
(19, 150, 1019, '2025-01-28 18:00:00', 'like'),
(20, 155, 1020, '2025-01-29 19:00:00', 'like');
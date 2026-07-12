CREATE TABLE IF NOT EXISTS users (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  username VARCHAR(100) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_users_username (username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS rooms (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  room_code VARCHAR(50) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_rooms_room_code (room_code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS matches (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  room_id BIGINT UNSIGNED NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_matches_room FOREIGN KEY (room_id) REFERENCES rooms(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS rounds (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  match_id BIGINT UNSIGNED NOT NULL,
  round_number INT NOT NULL,
  signal_time DATETIME(3) NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_rounds_match FOREIGN KEY (match_id) REFERENCES matches(id) ON DELETE CASCADE,
  INDEX idx_rounds_match_round (match_id, round_number)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS player_stats (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id BIGINT UNSIGNED NOT NULL,
  match_id BIGINT UNSIGNED NOT NULL,
  round_id BIGINT UNSIGNED NULL,
  reaction_time_ms INT NULL,
  is_winner TINYINT(1) NOT NULL DEFAULT 0,
  is_false_start TINYINT(1) NOT NULL DEFAULT 0,
  score_after_round INT NOT NULL DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_player_stats_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  CONSTRAINT fk_player_stats_match FOREIGN KEY (match_id) REFERENCES matches(id) ON DELETE CASCADE,
  CONSTRAINT fk_player_stats_round FOREIGN KEY (round_id) REFERENCES rounds(id) ON DELETE SET NULL,
  INDEX idx_player_stats_match (match_id),
  INDEX idx_player_stats_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Query analisis contoh:
-- 1. Rata-rata reaction time per pemain
-- SELECT u.username, AVG(ps.reaction_time_ms) AS avg_reaction_ms
-- FROM player_stats ps
-- JOIN users u ON u.id = ps.user_id
-- WHERE ps.reaction_time_ms IS NOT NULL
-- GROUP BY u.id, u.username
-- ORDER BY avg_reaction_ms ASC;
--
-- 2. Konsistensi pemain: max - min reaction time
-- SELECT u.username, MAX(ps.reaction_time_ms) - MIN(ps.reaction_time_ms) AS consistency_gap_ms
-- FROM player_stats ps
-- JOIN users u ON u.id = ps.user_id
-- WHERE ps.reaction_time_ms IS NOT NULL
-- GROUP BY u.id, u.username;

-- EngLearn Database Setup
-- Run this in phpMyAdmin or MySQL command line ONCE before using the PHP backend
-- Author: Abdullah Abbasi

CREATE DATABASE IF NOT EXISTS englearn_db
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

USE englearn_db;

-- Main results table (one row per exercise session)
CREATE TABLE IF NOT EXISTS exercise_results (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    student_name    VARCHAR(100) NOT NULL,
    exercise_type   ENUM('vocabulary','grammar','reading','spelling') NOT NULL,
    score           INT DEFAULT 0,
    correct_answers INT DEFAULT 0,
    wrong_answers   INT DEFAULT 0,
    total_questions INT DEFAULT 0,
    accuracy_pct    INT DEFAULT 0,
    wpm             INT DEFAULT 0,
    session_date    DATETIME NOT NULL,
    ip_address      VARCHAR(45),
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_student   (student_name),
    INDEX idx_type      (exercise_type),
    INDEX idx_date      (session_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Trial-level data (one row per question answered)
CREATE TABLE IF NOT EXISTS exercise_trials (
    id               INT AUTO_INCREMENT PRIMARY KEY,
    session_id       INT NOT NULL,
    student_name     VARCHAR(100),
    exercise_type    VARCHAR(50),
    question_data    TEXT,
    correct_answer   VARCHAR(200),
    student_answer   VARCHAR(200),
    is_correct       TINYINT(1) DEFAULT 0,
    reaction_time_ms INT DEFAULT 0,
    hints_used       INT DEFAULT 0,
    created_at       TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (session_id) REFERENCES exercise_results(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Sample data for testing the dashboard
INSERT INTO exercise_results (student_name, exercise_type, score, correct_answers, wrong_answers, total_questions, accuracy_pct, session_date) VALUES
('Ali Hassan',    'vocabulary', 150, 15, 5, 20, 75, NOW() - INTERVAL 1 DAY),
('Sara Khan',     'grammar',    120, 12, 3, 15, 80, NOW() - INTERVAL 2 DAY),
('Ahmad Raza',    'reading',    100, 4,  0,  4, 100, NOW() - INTERVAL 2 DAY),
('Fatima Malik',  'spelling',   135, 9,  3, 12, 75, NOW() - INTERVAL 3 DAY),
('Ali Hassan',    'grammar',    130, 13, 2, 15, 87, NOW() - INTERVAL 4 DAY),
('Zaid Hussain',  'vocabulary', 140, 14, 6, 20, 70, NOW() - INTERVAL 5 DAY),
('Sara Khan',     'spelling',   150, 10, 2, 12, 83, NOW() - INTERVAL 5 DAY),
('Ahmad Raza',    'vocabulary', 160, 16, 4, 20, 80, NOW() - INTERVAL 6 DAY),
('Hina Baig',     'reading',     75,  3,  1,  4, 75, NOW() - INTERVAL 7 DAY),
('Usman Ali',     'grammar',    110, 11, 4, 15, 73, NOW() - INTERVAL 8 DAY);

SELECT 'Database setup complete!' AS message;

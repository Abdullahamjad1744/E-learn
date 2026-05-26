<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit;
}

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    echo json_encode(['status' => 'error', 'message' => 'Method not allowed']);
    exit;
}

$data = json_decode(file_get_contents("php://input"), true);

if (!$data) {
    echo json_encode(['status' => 'error', 'message' => 'Invalid JSON']);
    exit;
}

/* ---------------- CLEAN INPUT ---------------- */
$student_name  = $data['student_name'] ?? 'Unknown';
$exercise_type = $data['exercise_type'] ?? 'unknown';
$score         = $data['score'] ?? 0;
$correct       = $data['correct'] ?? 0;
$wrong         = $data['wrong'] ?? 0;
$total         = $data['total'] ?? 0;
$accuracy      = $data['accuracy'] ?? 0;
$wpm           = $data['wpm'] ?? 0;
$session_date  = date("Y-m-d H:i:s");

/* ---------------- DB CONNECTION ---------------- */
try {
    $pdo = new PDO(
        "mysql:host=localhost;dbname=englearn_db;charset=utf8mb4",
        "root",
        "Qwertyytrewq1.",
        [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION
        ]
    );

    /* ---------------- INSERT ---------------- */
    $stmt = $pdo->prepare("
        INSERT INTO exercise_results 
        (student_name, exercise_type, score, correct_answers, wrong_answers, total_questions, accuracy_pct, wpm, session_date)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
    ");

    $stmt->execute([
        $student_name,
        $exercise_type,
        $score,
        $correct,
        $wrong,
        $total,
        $accuracy,
        $wpm,
        $session_date
    ]);

    echo json_encode([
        "status" => "success",
        "saved_to_db" => true,
        "message" => "Data saved successfully"
    ]);

} catch (Exception $e) {
    echo json_encode([
        "status" => "error",
        "saved_to_db" => false,
        "message" => $e->getMessage()
    ]);
}
?>
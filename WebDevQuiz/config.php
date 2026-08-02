<?php
/* Shared database connection, session, and reusable security helpers. */
session_start();
define('DB_HOST', 'localhost');
define('DB_NAME', 'quiz_db');
define('DB_USER', 'root');
define('DB_PASS', ''); // XAMPP's default MySQL password is empty.
try {
    $pdo = new PDO('mysql:host='.DB_HOST.';dbname='.DB_NAME.';charset=utf8mb4', DB_USER, DB_PASS, [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION, PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC]);
} catch (PDOException $exception) {
    exit('Database connection failed. Import database.sql and check config.php.');
}
function e(?string $value): string { return htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8'); }
function requireStudent(): void { if (empty($_SESSION['student_id'])) { header('Location: index.php'); exit; } }
function requireAdmin(): void { if (empty($_SESSION['admin_id'])) { header('Location: login.php'); exit; } }
function quizNav(string $active = ''): void { ?>
<nav class="navbar navbar-expand-lg navbar-dark app-nav"><div class="container"><a class="navbar-brand fw-bold" href="../index.php"><i class="bi bi-mortarboard-fill me-2"></i>AI Quiz</a><button class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#adminNav"><span class="navbar-toggler-icon"></span></button><div class="collapse navbar-collapse" id="adminNav"><ul class="navbar-nav ms-auto"><li class="nav-item"><a class="nav-link <?= $active==='dashboard'?'active':'' ?>" href="dashboard.php">Dashboard</a></li><li class="nav-item"><a class="nav-link <?= $active==='students'?'active':'' ?>" href="students.php">Students</a></li><li class="nav-item"><a class="nav-link <?= $active==='questions'?'active':'' ?>" href="questions.php">Questions</a></li><li class="nav-item"><a class="nav-link <?= $active==='results'?'active':'' ?>" href="results.php">Results</a></li><li class="nav-item"><a class="nav-link" href="login.php?logout=1">Logout</a></li></ul></div></div></nav>
<?php }

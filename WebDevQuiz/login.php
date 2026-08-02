<?php
require_once 'config.php';
if ($_SERVER['REQUEST_METHOD'] !== 'POST') { header('Location: index.php'); exit; }
$name = trim($_POST['student_name'] ?? ''); $college = trim($_POST['college_name'] ?? ''); $phone = trim($_POST['phone_number'] ?? '');
if (mb_strlen($name) < 2 || mb_strlen($college) < 2 || !preg_match('/^[0-9]{10}$/', $phone)) { header('Location: index.php?error='.urlencode('Please enter valid student details.')); exit; }
$check = $pdo->prepare('SELECT id FROM students WHERE phone_number = ?'); $check->execute([$phone]);
if ($check->fetch()) { header('Location: index.php?error='.urlencode('This phone number has already used its quiz attempt.')); exit; }
$insert = $pdo->prepare('INSERT INTO students (student_name, college_name, phone_number) VALUES (?, ?, ?)'); $insert->execute([$name, $college, $phone]);
$_SESSION['student_id'] = (int)$pdo->lastInsertId(); $_SESSION['quiz_started_at'] = time(); header('Location: quiz.php'); exit;

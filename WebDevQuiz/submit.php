<?php
require_once 'config.php'; requireStudent();
if($_SERVER['REQUEST_METHOD']!=='POST'){header('Location: quiz.php');exit;}
$already=$pdo->prepare('SELECT id FROM results WHERE student_id=?');$already->execute([$_SESSION['student_id']]);if($already->fetch()){header('Location: result.php');exit;}
$answers=json_decode($_POST['answers']??'{}',true);if(!is_array($answers))$answers=[];$remaining=max(0,min(1500,(int)($_POST['time_remaining']??0)));$taken=1500-$remaining;
$questions=$pdo->query('SELECT id,correct_answer FROM questions ORDER BY id LIMIT 25')->fetchAll();$correct=0;foreach($questions as $q){if(($answers[(string)$q['id']]??'')===$q['correct_answer'])$correct++;}$wrong=25-$correct;$percentage=round($correct*4,2);$status=$percentage>=50?'Pass':'Fail';
$save=$pdo->prepare('INSERT INTO results(student_id,score,percentage,correct_answers,wrong_answers,time_taken,status) VALUES(?,?,?,?,?,?,?)');$save->execute([$_SESSION['student_id'],$correct,$percentage,$correct,$wrong,$taken,$status]);unset($_SESSION['quiz_started_at']);header('Location: result.php');exit;

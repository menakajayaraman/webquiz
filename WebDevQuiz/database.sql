CREATE DATABASE IF NOT EXISTS quiz_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE quiz_db;

CREATE TABLE admins (id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, username VARCHAR(50) NOT NULL UNIQUE, password_hash VARCHAR(255) NOT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP) ENGINE=InnoDB;
CREATE TABLE students (id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, student_name VARCHAR(100) NOT NULL, college_name VARCHAR(150) NOT NULL, phone_number CHAR(10) NOT NULL UNIQUE, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, INDEX idx_students_name(student_name)) ENGINE=InnoDB;
CREATE TABLE questions (id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, topic VARCHAR(40) NOT NULL, question TEXT NOT NULL, option_a VARCHAR(255) NOT NULL, option_b VARCHAR(255) NOT NULL, option_c VARCHAR(255) NOT NULL, option_d VARCHAR(255) NOT NULL, correct_answer ENUM('a','b','c','d') NOT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, INDEX idx_questions_topic(topic)) ENGINE=InnoDB;
CREATE TABLE results (id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY, student_id INT UNSIGNED NOT NULL UNIQUE, score TINYINT UNSIGNED NOT NULL, percentage DECIMAL(5,2) NOT NULL, correct_answers TINYINT UNSIGNED NOT NULL, wrong_answers TINYINT UNSIGNED NOT NULL, time_taken INT UNSIGNED NOT NULL, status ENUM('Pass','Fail') NOT NULL, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, CONSTRAINT fk_result_student FOREIGN KEY(student_id) REFERENCES students(id) ON DELETE CASCADE, INDEX idx_results_rank(score,time_taken)) ENGINE=InnoDB;
INSERT INTO admins(username,password_hash) VALUES('admin','$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2uheWG/igi.');
INSERT INTO questions(topic,question,option_a,option_b,option_c,option_d,correct_answer) VALUES
('HTML','What does HTML stand for?','Hyper Text Markup Language','High Text Machine Language','Hyperlink Text Management Language','Home Tool Markup Language','a'),
('HTML','Which tag creates a hyperlink?','<link>','<a>','<href>','<url>','b'),
('HTML','Which HTML element is used for the largest heading?','<h6>','<heading>','<h1>','<head>','c'),
('HTML','Which attribute provides alternative text for an image?','src','alt','title','href','b'),
('HTML','Which semantic tag represents the main content?','<main>','<div>','<content>','<section>','a'),
('CSS','What does CSS stand for?','Computer Style Sheets','Cascading Style Sheets','Creative Style System','Colorful Style Sheets','b'),
('CSS','Which property changes text color?','font-color','text-color','color','foreground','c'),
('CSS','Which selector targets an element with id="header"?','.header','header','#header','*header','c'),
('CSS','Which property creates space inside an element border?','margin','padding','spacing','border-space','b'),
('CSS','Which value makes a flex container?','display: block','display: flex','position: flex','float: flex','b'),
('JavaScript','Which keyword declares a block-scoped variable?','var','let','define','variable','b'),
('JavaScript','Which method writes a message in the browser console?','console.log()','print()','log.console()','alert.log()','a'),
('JavaScript','What is the result type of typeof "hello"?','text','string','char','object','b'),
('JavaScript','Which operator checks value and type?','==','!=','===','=>','c'),
('JavaScript','Which method converts JSON text to an object?','JSON.stringify()','JSON.parse()','JSON.convert()','JSON.object()','b'),
('PHP','What symbol begins a PHP variable?','@','$','#','&','b'),
('PHP','Which superglobal receives form data sent with POST?','$_GET','$_POST','$_FORM','$_REQUESTS','b'),
('PHP','Which function safely hashes a password?','md5()','sha1()','password_hash()','encrypt()','c'),
('PHP','Which statement includes and requires a file?','attach','require_once','import','load','b'),
('PHP','Which operator joins strings in PHP?','+','.','&','::','b'),
('MySQL','Which command reads records from a table?','GET','SELECT','READ','FETCH','b'),
('MySQL','Which key uniquely identifies each row?','FOREIGN KEY','PRIMARY KEY','INDEX KEY','UNIQUE TEXT','b'),
('MySQL','Which clause filters rows in a SELECT query?','ORDER BY','WHERE','GROUP BY','HAVING','b'),
('MySQL','Which command adds a new row?','ADD','INSERT INTO','CREATE ROW','UPDATE','b'),
('MySQL','What does a foreign key create?','A password','A table backup','A relationship between tables','A duplicate record','c');

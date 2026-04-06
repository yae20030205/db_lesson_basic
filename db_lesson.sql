-- Q1
CREATE TABLE departments(
department_id  INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(20) NOT NULL,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
update_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Q2
ALTER TABLE people ADD department_id INT UNSIGNED AFTER email;

-- Q3
-- departments
INSERT INTO departments(name)
VALUES
('営業'),
('開発'),
('経理'),
('人事'),
('情報システム');

-- people
INSERT INTO people(name, email, department_id, age, gender)
VALUES
('加藤太郎', 'kato@gizumo.jp', 1, 25, 1),
('佐々木花子', 'sasaki@gizumo.jp', 1, 32, 2),
('町田一郎', 'machida@gizumo.jp', 1, 45, 1),
('小橋美咲', 'kobashi@gizumo.jp', 2, 29, 2),
('福井潤', 'fukui@gizumo.jp', 2, 38, 1),
('畑大輔', 'hata@gizumo.jp', 2, 41, 1),
('赤木優子', 'akagi@gizumo.jp', 2, 55, 2),
('直井拓也', 'naoi@gizumo.jp', 3, 60, 1),
('尾崎真里', 'ozaki@gizumo.jp', 4, 27, 2),
('藤井健', 'fujii@gizumo.jp', 5, 63, 1);

-- reports
INSERT INTO reports(person_id, content)
VALUES
(10, '新機能の実装を進めて動作確認まで完了した'),
(8, '既存顧客へのフォロー連絡と追加提案を行った'),
(12, 'データベース設計の見直しと改善を実施した'),
(14, '請求書の確認と仕訳処理を正確に実施した'),
(15, '採用面接の調整と応募者対応を行った'),
(16, '社内システムの保守点検と障害対応を実施した'),
(7, '本日は新規顧客への提案営業を行い商談を実施した'),
(11, 'バグの原因を調査して修正対応を行った'),
(9, '見積書を作成し顧客へ送付して対応を進めた'),
(13, 'コードレビューを行い品質向上に努めた');

-- Q4
SELECT * FROM people WHERE department_id IS NULL;
UPDATE people SET department_id = 2 WHERE person_id = 1;
UPDATE people SET department_id = 4 WHERE person_id = 2;
UPDATE people SET department_id = 1 WHERE person_id = 3;
UPDATE people SET department_id = 5 WHERE person_id = 4;
UPDATE people SET department_id = 3 WHERE person_id = 6;

-- Q5
SELECT * FROM people WHERE gender = 1 ORDER BY age DESC;

-- Q6
peopleというテーブルから営業のレコードを作成日順に名前、メールアドレス、年齢のカラムのみで取得するためのSQL文

-- Q7
SELECT name, FROM people WHERE age < 30 AND gender = 2 OR age BETWEEN 40 AND 49 AND gender = 1;

-- Q8
SELECT * FROM people WHERE department_id = 1 ORDER BY age ASC;

-- Q9
SELECT AVG(age) AS average_age FROM people WHERE gender = 2 AND department_id = 2;

-- Q10 
SELECT people.name, departments.name, reports.content
FROM people INNER JOIN reports ON people.person_id = reports.person_id 
INNER JOIN departments ON people.department_id = departments.department_id;

SELECT p.name, d.name, r.content 
FROM people AS p INNER JOIN reports AS r ON p.person_id = r.person_id
INNER JOIN departments AS d ON p.department_id = d.department_id;

SELECT p.name, d.name, r.content
FROM people p JOIN reports r ON p.person_id = r.person_id
JOIN departments d ON p.department_id = d.department_id;

SELECT p.name, d.name, r.content 
FROM people p JOIN reports r USING (person_id)
JOIN departments d USING (department_id);

-- Q11
SELECT p.name 
FROM people p LEFT OUTER JOIN reports r USING (person_id)
WHERE content IS NULL;
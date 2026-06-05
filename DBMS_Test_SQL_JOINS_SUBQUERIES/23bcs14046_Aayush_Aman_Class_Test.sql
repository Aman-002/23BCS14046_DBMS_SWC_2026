CREATE TABLE transactions
(
 transaction_id INT PRIMARY KEY,
 merchant_id INT,
 credit_card_id INT,
 amount INT,
 transaction_timestamp TIMESTAMP
);
INSERT INTO transactions
VALUES
(1, 101, 1, 100, '2022-09-25 12:00:00'),
(2, 101, 1, 100, '2022-09-25 12:08:00'),
(3, 101, 1, 100, '2022-09-25 12:28:00'),
(4, 102, 2, 300, '2022-09-25 12:00:00'),
(6, 102, 2, 400, '2022-09-25 14:00:00');

select count((t2.transaction_timestamp - t1.transaction_timestamp)) as temp
from 
transactions as t1
left join 
transactions as t2
on t1.credit_card_id = t2.credit_card_id
and 
t1.transaction_timestamp != t2.transaction_timestamp
and 
t1.amount = t2.amount
and t1.merchant_id = t2.merchant_id
where 
(t2.transaction_timestamp - t1.transaction_timestamp)::varchar <= '00:10:00' and
(t1.transaction_timestamp - t2.transaction_timestamp)::varchar <= '00:10:00' and
(t1.transaction_timestamp - t2.transaction_timestamp)::varchar <= '00:00:00'
group by t2.transaction_timestamp, t1.transaction_timestamp;




CREATE TABLE user_actions
(
 user_id INT,
 event_id INT,
 event_type VARCHAR(20),
 event_date TIMESTAMP
);
INSERT INTO user_actions
VALUES
(445, 7765, 'sign-in', '2022-06-05 12:00:00'),
(742, 6458, 'sign-in', '2022-06-10 12:00:00'),
(648, 3124, 'like', '2022-06-18 12:00:00'),
(445, 3634, 'like', '2022-07-05 12:00:00'),
(742, 1374, 'comment', '2022-07-15 12:00:00'),
(999, 5555, 'sign-in', '2022-07-20 12:00:00');

select split_part(split_part(event_date::varchar, ' ', 1),'-',2)::decimal from user_actions;

select split_part(split_part(ua1.event_date::varchar, ' ', 1),'-',2)::decimal as month,
count(split_part(split_part(ua1.event_date::varchar, ' ', 1),'-',2)::decimal)
from user_actions as ua1
full outer join 
user_actions as ua2
on ua1.user_id = ua2.user_id and
ua1.event_date != ua2.event_date
where 
split_part(split_part(ua1.event_date::varchar, ' ', 1),'-',2)::decimal
- split_part(split_part(ua2.event_date::varchar, ' ', 1),'-',2)::decimal = 1
group by 
split_part(split_part(ua1.event_date::varchar, ' ', 1),'-',2)::decimal;



CREATE TABLE Submissions (
 sub_id INT,
 parent_id INT
);
INSERT INTO Submissions (sub_id, parent_id) VALUES
(1, NULL),
(2, NULL),
(1, NULL),
(12, NULL),
(3, 1),
(5, 2),
(3, 1),
(4, 1),
(9, 1),
(10, 2),
(6, 7);


select distinct s1.sub_id as post_id,
(
	select count(distinct s2.sub_id) from submissions as s2
	where s2.parent_id = s1.sub_id
) as number_of_comments
from 
submissions as s1
where s1.parent_id is null;



-- CREATE TABLE StudentScores (
--     Sname VARCHAR(10),
--     Sid VARCHAR(5),
--     Marks INT
-- );


-- INSERT INTO StudentScores (Sname, Sid, Marks) VALUES 
-- ('A', 'X', 75),
-- ('A', 'Y', 75),
-- ('A', 'Z', 80),
-- ('B', 'X', 90),
-- ('B', 'Y', 91)

-- select sname,
-- (select sum(marks) from (select max(marks) from studentscores as s1
-- where s1.sid = s.sid and s1.marks < 
-- (select max(marks) from studentscores))) as  TotalMarks
-- from studentscores as s
-- group by sname;





















RESET ROLE;
BEGIN;
INSERT INTO public.students VALUES (9001,'Test1','CSE',6.99),(9002,'Test2','CSE',7.00),(9003,'Test3','CSE',7.01),(9004,'Test4','ECE',9.00),(9005,'Test5','ME',9.00),(9006,'Test6','IT',9.00);
SET LOCAL ROLE rls_viewer;
SELECT * FROM public.students WHERE id BETWEEN 9001 AND 9006 ORDER BY id;
-- Execute the preceding statements first to see the output, then execute below in same tab.
ROLLBACK;
RESET ROLE;
SELECT current_user AS active_role,count(*) AS total_students,count(*) FILTER (WHERE id BETWEEN 9001 AND 9006) AS temporary_records FROM public.students;

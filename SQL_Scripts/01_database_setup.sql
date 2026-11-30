-- Reconstructed fixture: run ONLY in a fresh disposable database as postgres.
BEGIN;
DO $$ BEGIN
 IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname='rls_viewer') THEN
 CREATE ROLE rls_viewer NOLOGIN NOSUPERUSER NOBYPASSRLS;
 END IF;
END $$;
CREATE TABLE public.students (id integer PRIMARY KEY, name text, department text, cgpa numeric);
INSERT INTO public.students VALUES (101,'Rahul','CSE',8.5),(102,'Arjun','ECE',8.0),(103,'Priya','CSE',6.5),(104,'Kiran','ME',7.5),(105,'Sneha','CSE',9.0);
CREATE FUNCTION public.hidden_student_check(dept text, marks numeric) RETURNS boolean
LANGUAGE sql SECURITY DEFINER SET search_path TO pg_catalog, public
AS $$ SELECT dept = 'CSE' AND marks >= 7.0; $$;
ALTER TABLE public.students ENABLE ROW LEVEL SECURITY;
CREATE POLICY student_access_policy ON public.students FOR SELECT TO rls_viewer USING (public.hidden_student_check(department,cgpa));
GRANT USAGE ON SCHEMA public TO rls_viewer;
GRANT SELECT ON public.students TO rls_viewer;
GRANT EXECUTE ON FUNCTION public.hidden_student_check(text,numeric) TO rls_viewer;
COMMIT;

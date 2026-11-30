RESET ROLE;
SELECT * FROM public.students ORDER BY id;
SELECT rolname, rolsuper, rolbypassrls, rolcanlogin FROM pg_roles WHERE rolname='rls_viewer';
SELECT policyname, roles, cmd, qual FROM pg_policies WHERE schemaname='public' AND tablename='students';
SELECT relrowsecurity, relforcerowsecurity FROM pg_class WHERE oid='public.students'::regclass;
SET ROLE rls_viewer;
SELECT * FROM public.students ORDER BY id;
EXPLAIN (VERBOSE, COSTS OFF) SELECT id,name,department,cgpa FROM public.students ORDER BY id;
RESET ROLE;

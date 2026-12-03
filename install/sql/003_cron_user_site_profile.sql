-- The cron user of the site runs the site jobs (e.g. the weekly duplicate detection, ctsms#590) and needs a site profile
-- to read and update its site's jobs: DEPARTMENT_USER_DEPARTMENT (its own site), unless it has a site profile already.
-- The ctsms upgrade gives users without a site profile DEPARTMENT_NO_ACCESS: that one is replaced (one profile per group).
update USER_PERMISSION_PROFILE p
set profile = 'DEPARTMENT_USER_DEPARTMENT',
 version = p.version + 1,
 modified_timestamp = now()
from USERS u
where p.user_fk = u.id
  and u.name in ('my_department_cron')
  and p.profile = 'DEPARTMENT_NO_ACCESS';
insert into USER_PERMISSION_PROFILE
 (id, profile, active, version, modified_timestamp, user_fk, modified_user_fk)
select
 nextval('hibernate_sequence'),
 'DEPARTMENT_USER_DEPARTMENT',
 true,
 0,
 now(),
 u.id,
 u.id
from USERS u
where u.name in ('my_department_cron')
  and not exists (select 1 from USER_PERMISSION_PROFILE p where p.user_fk = u.id
    and p.profile in ('DEPARTMENT_ALL_DEPARTMENTS', 'DEPARTMENT_USER_DEPARTMENT', 'DEPARTMENT_IDENTITY_DEPARTMENT', 'DEPARTMENT_NO_ACCESS'));

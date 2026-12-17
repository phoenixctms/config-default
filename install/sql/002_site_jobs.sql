-- Site jobs, run by the job dispatcher (global cron lines dbtool -rfj/-rdj/-rwj/-rmj -asd cron) as the cron user of each site.
-- Created once, for a site
--   - whose cron login is stored (secret cron/<site>): without it the jobs cannot run, and the notification jobs would also
--     keep the global -pn/-sn cron lines from sending the notifications of the site;
--   - that has no site jobs yet: a job deleted in the Jobs tab of the site does not come back with the next upgrade.
-- Here for the site my_department of this configuration only: other sites get theirs in the Jobs tab of the site. A fresh
-- install applies this file again after storing the login (init_database.sh), an upgrade that stored one too (upgrade.sh).

\set cron_login `test -s "${CTSMS_SECRETS:-/ctsms/secrets}/cron/my_department" && echo 1 || echo 0`
\if :cron_login
insert into JOB (ID, ENCRYPTED_FILE, EMAIL_RECIPIENTS, STATUS, MODIFIED_TIMESTAMP, VERSION, TYPE_FK, MODIFIED_USER_FK, DEPARTMENT_FK)
select nextval('hibernate_sequence'), false, null, 'CREATED', now(), 0, t.ID, u.ID, d.ID
from DEPARTMENT d
  join USERS u on u.NAME = 'my_department_cron'
  join JOB_TYPE t on t.MODULE = 'DEPARTMENT_JOB' and t.NAME_L10N_KEY in ('send_mass_mails', 'detect_duplicate_probands', 'perform_deferred_delete_all', 'prepare_notifications', 'send_notifications')
where d.NAME_L10N_KEY = 'my_department'
  and not exists (select 1 from JOB j where j.DEPARTMENT_FK = d.ID);
\else
\echo no cron login of site my_department stored, no site jobs created
\endif

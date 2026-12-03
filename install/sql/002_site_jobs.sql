-- Site jobs replacing the lines of the per-site cron files (ctsms department module, ctsms#590): run by the job dispatcher
-- (global cron lines dbtool -rfj/-rdj/-rwj/-rmj -asd cron) as the cron user of each site. Here for the site my_department of
-- this configuration only (other sites get theirs in the Jobs tab of the site; their notifications are sent by the global
-- -pn/-sn cron lines until they have notification site jobs). One job per type, only if the site has none of that type yet;
-- nothing happens before the cron user exists (a fresh install applies install/sql again after creating the users).

insert into JOB (ID, ENCRYPTED_FILE, EMAIL_RECIPIENTS, STATUS, MODIFIED_TIMESTAMP, VERSION, TYPE_FK, MODIFIED_USER_FK, DEPARTMENT_FK)
select nextval('hibernate_sequence'), false, null, 'CREATED', now(), 0, t.ID, u.ID, d.ID
from DEPARTMENT d
  join USERS u on u.NAME = 'my_department_cron'
  join JOB_TYPE t on t.NAME_L10N_KEY = 'send_mass_mails' and t.MODULE = 'DEPARTMENT_JOB'
where d.NAME_L10N_KEY = 'my_department'
  and not exists (select 1 from JOB j where j.DEPARTMENT_FK = d.ID and j.TYPE_FK = t.ID);

insert into JOB (ID, ENCRYPTED_FILE, EMAIL_RECIPIENTS, STATUS, MODIFIED_TIMESTAMP, VERSION, TYPE_FK, MODIFIED_USER_FK, DEPARTMENT_FK)
select nextval('hibernate_sequence'), false, null, 'CREATED', now(), 0, t.ID, u.ID, d.ID
from DEPARTMENT d
  join USERS u on u.NAME = 'my_department_cron'
  join JOB_TYPE t on t.NAME_L10N_KEY = 'detect_duplicate_probands' and t.MODULE = 'DEPARTMENT_JOB'
where d.NAME_L10N_KEY = 'my_department'
  and not exists (select 1 from JOB j where j.DEPARTMENT_FK = d.ID and j.TYPE_FK = t.ID);

insert into JOB (ID, ENCRYPTED_FILE, EMAIL_RECIPIENTS, STATUS, MODIFIED_TIMESTAMP, VERSION, TYPE_FK, MODIFIED_USER_FK, DEPARTMENT_FK)
select nextval('hibernate_sequence'), false, null, 'CREATED', now(), 0, t.ID, u.ID, d.ID
from DEPARTMENT d
  join USERS u on u.NAME = 'my_department_cron'
  join JOB_TYPE t on t.NAME_L10N_KEY = 'perform_deferred_delete_all' and t.MODULE = 'DEPARTMENT_JOB'
where d.NAME_L10N_KEY = 'my_department'
  and not exists (select 1 from JOB j where j.DEPARTMENT_FK = d.ID and j.TYPE_FK = t.ID);

insert into JOB (ID, ENCRYPTED_FILE, EMAIL_RECIPIENTS, STATUS, MODIFIED_TIMESTAMP, VERSION, TYPE_FK, MODIFIED_USER_FK, DEPARTMENT_FK)
select nextval('hibernate_sequence'), false, null, 'CREATED', now(), 0, t.ID, u.ID, d.ID
from DEPARTMENT d
  join USERS u on u.NAME = 'my_department_cron'
  join JOB_TYPE t on t.NAME_L10N_KEY = 'prepare_notifications' and t.MODULE = 'DEPARTMENT_JOB'
where d.NAME_L10N_KEY = 'my_department'
  and not exists (select 1 from JOB j where j.DEPARTMENT_FK = d.ID and j.TYPE_FK = t.ID);

insert into JOB (ID, ENCRYPTED_FILE, EMAIL_RECIPIENTS, STATUS, MODIFIED_TIMESTAMP, VERSION, TYPE_FK, MODIFIED_USER_FK, DEPARTMENT_FK)
select nextval('hibernate_sequence'), false, null, 'CREATED', now(), 0, t.ID, u.ID, d.ID
from DEPARTMENT d
  join USERS u on u.NAME = 'my_department_cron'
  join JOB_TYPE t on t.NAME_L10N_KEY = 'send_notifications' and t.MODULE = 'DEPARTMENT_JOB'
where d.NAME_L10N_KEY = 'my_department'
  and not exists (select 1 from JOB j where j.DEPARTMENT_FK = d.ID and j.TYPE_FK = t.ID);

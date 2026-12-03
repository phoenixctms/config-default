-- Site names: moved from properties/ctsms-departments*.properties into the database (ctsms department module, ctsms#590),
-- where they are edited on the L10n tab of a site. First revision per language, only if there is none yet.
-- A fresh install applies install/sql before any user exists (a revision needs its author): init_database.sh applies this file again after creating the first user.
insert into L10N_TEXT
 (id, bundle, locale, text, version, modified_timestamp, modified_user_fk)
select
 nextval('hibernate_sequence'),
 'DEPARTMENT_NAMES',
 '',
 $names$my_department=My Site
$names$,
 0,
 now(),
 (select min(id) from USERS)
where not exists (select 1 from L10N_TEXT where bundle = 'DEPARTMENT_NAMES' and locale = '')
  and exists (select 1 from USERS);

insert into L10N_TEXT
 (id, bundle, locale, text, version, modified_timestamp, modified_user_fk)
select
 nextval('hibernate_sequence'),
 'DEPARTMENT_NAMES',
 'de',
 $names$my_department=Meine Site
$names$,
 0,
 now(),
 (select min(id) from USERS)
where not exists (select 1 from L10N_TEXT where bundle = 'DEPARTMENT_NAMES' and locale = 'de')
  and exists (select 1 from USERS);

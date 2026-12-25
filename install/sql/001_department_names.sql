-- Site names: moved from properties/ctsms-departments*.properties into the database (ctsms department module, ctsms#590),
-- where they are edited on the L10n tab of a site. First revision per language, only if there is none yet.
-- No author (the revision was written by this script, not by a user), so it is applied on a fresh install too (ctsms#621).
insert into BUNDLE_TEXT
 (id, bundle, locale, text, version, modified_timestamp, modified_user_fk)
select
 nextval('hibernate_sequence'),
 'DEPARTMENT_NAMES',
 '',
 $names$my_department=My Site
$names$,
 0,
 now(),
 null
where not exists (select 1 from BUNDLE_TEXT where bundle = 'DEPARTMENT_NAMES' and locale = '');

insert into BUNDLE_TEXT
 (id, bundle, locale, text, version, modified_timestamp, modified_user_fk)
select
 nextval('hibernate_sequence'),
 'DEPARTMENT_NAMES',
 'de',
 $names$my_department=Meine Site
$names$,
 0,
 now(),
 null
where not exists (select 1 from BUNDLE_TEXT where bundle = 'DEPARTMENT_NAMES' and locale = 'de');

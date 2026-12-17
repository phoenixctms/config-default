#!/bin/bash
# The settings of this host in the config files of /ctsms/bulk_processor. Run after the installation (init_database.sh) and
# after each upgrade (upgrade.sh), which puts the original config files back.

PROJECTS=/ctsms/bulk_processor/CTSMS/BulkProcessor/Projects

# Signup logs in with the stored credentials of the signup users (secret signup/<user>):
for SECRET in /ctsms/secrets/signup/my_department_signup_*; do
  if [ -f "$SECRET" ]; then
    SIGNUP_USER=$(basename "$SECRET")
    sed -r -i "s|^( +)password: '$SIGNUP_USER'|\1secret: 'signup/$SIGNUP_USER'|" "$PROJECTS/WebApps/Signup/settings.yml"
  fi
done

# the ETL configs log in with the cron JWT (the secret is refreshed after a password change of the cron user):
if [ -f /ctsms/secrets/cron/my_department ]; then
  for PROJECT in Criteria Duplicates EcrfExporter EcrfImporter InquiryExporter InquiryImporter AccountCreator; do
    sed -r -i "s|ctsmsrestapi_password.*|ctsmsrestapi_password = secret:cron/my_department|" "$PROJECTS/ETL/$PROJECT/config.cfg"
  done
fi

# the address of this host for links, unless another one was set in the config files:
IP=$(hostname -I | awk '{print $1}')
for SETTINGS in ETL/AccountCreator ETL/EcrfExporter ETL/EcrfImporter ETL/InquiryExporter ETL/InquiryImporter WebApps/Signup; do
  sed -r -i "s|^ctsms_base_uri: 'https://127\.0\.0\.1(:8080)?'|ctsms_base_uri: 'https://${IP}'|" "$PROJECTS/$SETTINGS/settings.yml"
done

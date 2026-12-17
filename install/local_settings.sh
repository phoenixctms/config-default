#!/bin/bash
# What the config files cannot contain, as it depends on the host. Run after the installation (init_database.sh) and after
# each upgrade (upgrade.sh), which puts the original config files back.

PROJECTS=/ctsms/bulk_processor/CTSMS/BulkProcessor/Projects

# settings.yml of Signup refers to the stored logins of the signup users (secret signup/<user>). Installations from before
# 2026-12-08 have none, and the password of these users is their name:
for SIGNUP_USER in $(sed -r -n "s|^ +secret: 'signup/(my_department_signup_[a-z]+)'.*|\1|p" "$PROJECTS/WebApps/Signup/settings.yml"); do
  if [ ! -f "/ctsms/secrets/signup/$SIGNUP_USER" ]; then
    printf 'username=%s\npassword=%s\n' "$SIGNUP_USER" "$SIGNUP_USER" | sudo -u ctsms /ctsms/dbtool.sh -ss "signup/$SIGNUP_USER" \
      || echo "WARNING: the login of $SIGNUP_USER could not be stored, Signup does not work without it - run this script again: $0"
  fi
done

# the address of this host for links, unless another one was set in the config files:
IP=$(hostname -I | awk '{print $1}')
for SETTINGS in ETL/AccountCreator ETL/EcrfExporter ETL/EcrfImporter ETL/InquiryExporter ETL/InquiryImporter WebApps/Signup; do
  sed -r -i "s|^ctsms_base_uri: 'https://127\.0\.0\.1(:8080)?'|ctsms_base_uri: 'https://${IP}'|" "$PROJECTS/$SETTINGS/settings.yml"
done

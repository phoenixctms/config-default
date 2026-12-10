Phoenix CTMS
=====

This repository is a supplemental part of the Phoenix CTMS platform, see [https://github.com/phoenixctms/ctsms](https://github.com/phoenixctms/ctsms).

## Default configuration

The configuration a new Phoenix CTMS server starts with. [install-debian](https://github.com/phoenixctms/install-debian) unpacks it to `/ctsms`, unless you name a configuration repository of your own.

| Path | Content |
|------|---------|
| `properties/` | Settings and label overrides. Values found here take priority over those shipped with ctsms (`CTSMS_PROPERTIES=/ctsms/properties`). |
| `java/` | Site-specific Java classes, with examples for a custom CV PDF and visit schedule Excel file (`CTSMS_JAVA=/ctsms/java`). |
| `pdf_templates/` | PDF templates with their `.docx` sources, fonts and images. |
| `excel_templates/` | Excel form templates. |
| `bulk_processor/` | Configuration of the [bulk-processor](https://github.com/phoenixctms/bulk-processor) projects: ETL jobs, diagram rendering and the Signup web app with its translations (`i18n/*.po`). |
| `external_files/` | Uploaded files are stored here. Empty in the repository. |
| `install/` | Server setup, see below. |

### Server setup

| Path in `install/` | Purpose | Runs on |
|------|---------|---------|
| `sql/*.sql` | Database changes, applied in order of their file names | install, upgrade |
| `init_database.sh` | Imports the [master data](https://github.com/phoenixctms/master-data); creates the first site `my_department` and its users | install |
| `install_apache.sh`, `apache/` | Apache setup | install |
| `install_cron.sh`, `cron/` | Cron jobs | install, upgrade |
| `sysctl/` | Kernel settings | install, upgrade |
| `environment` | Optional, not included: Java memory settings (`XMS`, `XMX`, `XSS`, `PERM`) | install, upgrade |

The SQL files run again on every upgrade, so write them so that running them twice does no harm.

## Using your own configuration

1. Copy this repository to a private one and keep the folder layout.
2. Change what you need. Leave passwords out.
3. Pass it to the installer or upgrade as `OWNER/repo`, see [Private site config](https://github.com/phoenixctms/install-debian#private-site-config).

Your repository needs the branch or tag you install, e.g. `master`.

An upgrade deletes `/ctsms` and creates it again. Only `external_files` and `secrets` are kept, so **make changes in the repository, not on the server**.

## License

[LGPL 2.1](LICENSE)

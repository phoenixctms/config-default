#!/bin/bash
# Render the workflow state diagram images for the tooltips: one process.pl run
# per language (settings file), several languages at the same time.
# RENDER_JOBS sets how many run at once (default: number of CPUs).

cd "$(dirname "$0")" || exit 1

settings="settings.cfg settings_de.cfg settings_da.cfg settings_es.cfg settings_fi.cfg settings_fr.cfg settings_hr.cfg settings_hu.cfg settings_it.cfg settings_ja.cfg settings_ko.cfg settings_nl.cfg settings_pt.cfg settings_ro.cfg settings_sk.cfg settings_sl.cfg settings_sv.cfg settings_tr.cfg settings_uk.cfg settings_ru.cfg settings_ln.cfg settings_sw.cfg settings_yo.cfg settings_ig.cfg settings_ff.cfg settings_ar.cfg settings_kg.cfg settings_hi.cfg settings_zh.cfg settings_cs.cfg settings_pl.cfg settings_lv.cfg settings_lt.cfg"

tasks="--task=create_ecrfstatustype_diagram --task=create_courseparticipationstatustype_diagrams --task=create_privacyconsentstatustype_diagram --task=create_trialstatustype_diagram --task=create_probandliststatustype_diagram --task=create_ecrffieldstatustype_diagrams --task=create_massmailstatustype_diagram"

perl process.pl --config=config.cfg --settings=settings.cfg --task=cleanup_all --force || exit 1

# xargs exits non-zero if a language fails
printf '%s\n' $settings | xargs -P "${RENDER_JOBS:-$(nproc)}" -I{} perl process.pl --config=config.cfg --settings={} $tasks

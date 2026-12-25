package org.phoenixctms.ctsms.excel;

/**
 * Example of a visit schedule spreadsheet writer of one's own: it adds a note to the left part of the page header.
 * Whatever is not overridden here is done by VisitScheduleExcelWriter.
 *
 * To use it, set in ctsms-visitschedule-excel-settings.properties:
 * painter_class=org.phoenixctms.ctsms.excel.MyVisitScheduleExcelWriter
 * painter_source_files=org/phoenixctms/ctsms/excel/MyVisitScheduleExcelWriter.java
 *
 * The writer is created with the site whose settings and labels apply (departmentId, null for those of the files): pass it
 * on to the lookups (Settings.get...(key, Bundle.VISIT_SCHEDULE_EXCEL, departmentId, default),
 * L10nUtil.getVisitScheduleExcelLabel(locale, departmentId, ...)).
 */
public class MyVisitScheduleExcelWriter extends VisitScheduleExcelWriter {

	// the constructor ExcelWriterFactory calls:
	public MyVisitScheduleExcelWriter(Long departmentId, boolean omitFields, Styles style) {
		super(departmentId, omitFields, style);
	}

	@Override
	protected void appendHeaderFooter(ExcelHeaderFooter header, ExcelHeaderFooter footer) throws Exception {
		super.appendHeaderFooter(header, footer);
		header.getLeft().append(" (test)");
	}
}

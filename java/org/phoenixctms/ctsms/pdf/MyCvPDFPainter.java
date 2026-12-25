package org.phoenixctms.ctsms.pdf;

import java.io.IOException;

import org.apache.pdfbox.pdmodel.PDPage;
import org.apache.pdfbox.pdmodel.PDPageContentStream;
import org.phoenixctms.ctsms.util.L10nUtil;
import org.phoenixctms.ctsms.util.L10nUtil.Locales;
import org.phoenixctms.ctsms.util.Settings;
import org.phoenixctms.ctsms.util.Settings.Bundle;

/**
 * Example of a CV PDF painter of one's own: it draws the page number in the middle of the footer line (CVPDFPainter
 * draws it at the right end). Whatever is not overridden here is done by CVPDFPainter.
 *
 * To use it, set in ctsms-cv-pdf-settings.properties:
 * painter_class=org.phoenixctms.ctsms.pdf.MyCvPDFPainter
 * painter_source_files=org/phoenixctms/ctsms/pdf/MyCvPDFPainter.java
 *
 * Settings and labels are read with getDepartmentId(), the site of the staff of the page: a site can have its own (Settings tab of the site).
 */
public class MyCvPDFPainter extends CVPDFPainter {

	@Override
	protected void drawPageNumber(PDFImprinter writer, PDPage page, int pageNumber, int totalPages) throws IOException {
		float leftMargin = Settings.getFloat(CVPDFSettingCodes.PAGE_LEFT_MARGIN, Bundle.CV_PDF, getDepartmentId(), CVPDFDefaultSettings.PAGE_LEFT_MARGIN);
		float rightMargin = Settings.getFloat(CVPDFSettingCodes.PAGE_RIGHT_MARGIN, Bundle.CV_PDF, getDepartmentId(), CVPDFDefaultSettings.PAGE_RIGHT_MARGIN);
		PDPageContentStream contentStream = writer.openContentStream(page);
		PDFUtil.renderTextLine(
				contentStream,
				fontA,
				PDFUtil.FontSize.TINY,
				Settings.getColor(CVPDFSettingCodes.TEXT_COLOR, Bundle.CV_PDF, getDepartmentId(), CVPDFDefaultSettings.TEXT_COLOR),
				L10nUtil.getCVPDFLabel(Locales.CV_PDF, getDepartmentId(), CVPDFLabelCodes.PAGE_NUMBER, "", pageNumber, totalPages),
				leftMargin + (pageWidth - leftMargin - rightMargin) / 2.0f,
				Settings.getFloat(CVPDFSettingCodes.PAGE_LOWER_MARGIN, Bundle.CV_PDF, getDepartmentId(), CVPDFDefaultSettings.PAGE_LOWER_MARGIN), PDFUtil.Alignment.BOTTOM_CENTER);
		writer.closeContentStream();
	}
}

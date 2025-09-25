package org.nishgrid.clienterp.service;

import com.lowagie.text.*;
import com.lowagie.text.pdf.*;
import jakarta.persistence.EntityNotFoundException;
import org.nishgrid.clienterp.model.BankDetails;
import org.nishgrid.clienterp.model.Customer;
import org.nishgrid.clienterp.model.SalesInvoice;
import org.nishgrid.clienterp.model.SalesItem;
import org.nishgrid.clienterp.repository.BankDetailsRepository;
import org.nishgrid.clienterp.repository.SalesInvoiceRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.awt.Color;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.nio.file.Paths;
import java.text.DecimalFormat;
import java.time.format.DateTimeFormatter;
import java.util.Optional;

@Service
public class InvoicePrintService {

    private static final Logger logger = LoggerFactory.getLogger(InvoicePrintService.class);

    @Autowired
    private SalesInvoiceRepository invoiceRepository;
    @Autowired
    private BankDetailsRepository bankDetailsRepository;

    @Value("${file.storage.path}")
    private String fileStoragePath;

    private static final String COMPANY_NAME = "Rameshwar Prasad Gupta & Son's";
    private static final String COMPANY_ADDRESS = "Purani Bazar, Sonar Patti, Muzaffarpur - 842002, Bihar (10)";
    private static final String COMPANY_CONTACT = "Phone: +91 9708615000, +91 9431285747";
    private static final String COMPANY_TAGLINE = "DIAMOND | GOLD | PLATINUM | SILVER";
    private static final String COMPANY_GSTIN = "10AGKPG0176F1ZZ";

    private static final Color COLOR_PRIMARY_TEXT = new Color(18, 18, 18);
    private static final Color COLOR_SECONDARY_TEXT = new Color(100, 100, 100);
    private static final Color COLOR_ACCENT = new Color(128, 0, 0);
    private static final Color COLOR_BORDER = new Color(220, 220, 220);
    private static final Color COLOR_TABLE_HEADER_BG = new Color(245, 245, 245);
    private static final Color COLOR_GRAND_TOTAL_BG = new Color(230, 230, 230);

    private static final Font FONT_COMPANY_NAME = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 22, COLOR_ACCENT);
    private static final Font FONT_COMPANY_DETAILS = FontFactory.getFont(FontFactory.HELVETICA, 9, COLOR_PRIMARY_TEXT);
    private static final Font FONT_TERMS = FontFactory.getFont(FontFactory.HELVETICA, 8, COLOR_SECONDARY_TEXT);
    private static final Font FONT_INVOICE_TITLE = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 14, COLOR_PRIMARY_TEXT);
    private static final Font FONT_BODY = FontFactory.getFont(FontFactory.HELVETICA, 8, COLOR_PRIMARY_TEXT);
    private static final Font FONT_BODY_BOLD = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 8, COLOR_PRIMARY_TEXT);
    private static final Font FONT_TABLE_HEADER = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 7, COLOR_PRIMARY_TEXT);

    private static final DecimalFormat DF = new DecimalFormat("#,##,##0.00");
    private static final BigDecimal TWO = new BigDecimal("2");

    private BigDecimal toBigDecimal(Double value) {
        return Optional.ofNullable(value).map(Object::toString).map(BigDecimal::new).orElse(BigDecimal.ZERO);
    }

    private String formatNumber(Object value) {
        if (value == null) return "0.00";
        if (value instanceof BigDecimal bd) return DF.format(bd);
        if (value instanceof Number num) return DF.format(num.doubleValue());
        try {
            return DF.format(new BigDecimal(value.toString()));
        } catch (Exception e) {
            return "0.00";
        }
    }

    @Transactional(readOnly = true)
    public byte[] generateInvoicePdf(Long invoiceId) {
        SalesInvoice invoice = invoiceRepository.findByIdWithItems(invoiceId)
                .orElseThrow(() -> new EntityNotFoundException("Invoice not found: " + invoiceId));
        BankDetails bankDetail = bankDetailsRepository.findByStatus(BankDetails.Status.Active).stream().findFirst().orElse(null);

        try (ByteArrayOutputStream baos = new ByteArrayOutputStream()) {
            Document document = new Document(PageSize.A4, 36, 36, 36, 36);
            PdfWriter writer = PdfWriter.getInstance(document, baos);
            writer.setPageEvent(new WatermarkPageEvent());
            document.open();

            addHeader(document);
            addCustomerAndInvoiceDetails(document, invoice);
            addItemsTable(document, invoice);
            addFooter(document, invoice, bankDetail);

            document.close();
            return baos.toByteArray();
        } catch (DocumentException | IOException e) {
            logger.error("Error generating PDF for invoiceId {}: {}", invoiceId, e.getMessage(), e);
            throw new RuntimeException("Error generating PDF", e);
        }
    }

    private void addHeader(Document document) throws DocumentException {
        Paragraph headerParagraph = new Paragraph();
        headerParagraph.setAlignment(Element.ALIGN_CENTER);

        headerParagraph.add(new Chunk(COMPANY_NAME, FONT_COMPANY_NAME));
        headerParagraph.add(Chunk.NEWLINE);
        headerParagraph.add(new Chunk(COMPANY_TAGLINE, FONT_COMPANY_DETAILS));
        headerParagraph.add(Chunk.NEWLINE);
        headerParagraph.add(new Chunk(COMPANY_ADDRESS, FONT_COMPANY_DETAILS));
        headerParagraph.add(Chunk.NEWLINE);
        headerParagraph.add(new Chunk(COMPANY_CONTACT, FONT_COMPANY_DETAILS));
        headerParagraph.add(Chunk.NEWLINE);
        headerParagraph.add(new Chunk("GSTIN: " + COMPANY_GSTIN, FONT_COMPANY_DETAILS));

        PdfPTable headerTable = new PdfPTable(1);
        headerTable.setWidthPercentage(100);
        headerTable.getDefaultCell().setBorder(Rectangle.NO_BORDER);
        headerTable.setSpacingAfter(15);
        headerTable.addCell(headerParagraph);

        document.add(headerTable);
    }

    private void addCustomerAndInvoiceDetails(Document document, SalesInvoice invoice) throws DocumentException {
        PdfPTable mainTable = new PdfPTable(new float[]{6, 4});
        mainTable.setWidthPercentage(100);
        mainTable.setSpacingAfter(15);

        PdfPTable customerInfoTable = new PdfPTable(new float[]{1.5f, 4.5f});
        customerInfoTable.setWidthPercentage(100);

        customerInfoTable.addCell(createBorderedInnerCell("Bill To:", Element.ALIGN_LEFT, FONT_BODY_BOLD, 2));
        Customer customer = invoice.getCustomer();
        if (customer != null) {
            customerInfoTable.addCell(createBorderedInnerCell(customer.getName(), Element.ALIGN_LEFT, FONT_BODY_BOLD, 2));
            customerInfoTable.addCell(createBorderedInnerCell(customer.getAddress() != null ? customer.getAddress() : "N/A", Element.ALIGN_LEFT, FONT_BODY, 2));
            customerInfoTable.addCell(createBorderedInnerCell("Mobile:", Element.ALIGN_LEFT, FONT_BODY));
            customerInfoTable.addCell(createBorderedInnerCell(customer.getMobile(), Element.ALIGN_LEFT, FONT_BODY_BOLD));
        }
        String gstin = customer != null && customer.getGstin() != null ? customer.getGstin() : "Unregistered";
        customerInfoTable.addCell(createBorderedInnerCell("State:", Element.ALIGN_LEFT, FONT_BODY));
        customerInfoTable.addCell(createBorderedInnerCell("Bihar (10)", Element.ALIGN_LEFT, FONT_BODY_BOLD));
        customerInfoTable.addCell(createBorderedInnerCell("GSTIN:", Element.ALIGN_LEFT, FONT_BODY));
        customerInfoTable.addCell(createBorderedInnerCell(gstin, Element.ALIGN_LEFT, FONT_BODY_BOLD));
        mainTable.addCell(customerInfoTable);

        PdfPTable invoiceInfoTable = new PdfPTable(2);
        invoiceInfoTable.setWidthPercentage(100);
        PdfPCell titleCell = createInnerCell("TAX INVOICE", Element.ALIGN_CENTER, FONT_INVOICE_TITLE, 2);
        titleCell.setBackgroundColor(COLOR_TABLE_HEADER_BG);
        titleCell.setBorder(Rectangle.BOX);
        titleCell.setBorderColor(COLOR_BORDER);
        titleCell.setPadding(8);
        invoiceInfoTable.addCell(titleCell);
        invoiceInfoTable.addCell(createBorderedInnerCell("Invoice No:", Element.ALIGN_LEFT, FONT_BODY));
        invoiceInfoTable.addCell(createBorderedInnerCell(String.valueOf(invoice.getInvoiceNo()), Element.ALIGN_RIGHT, FONT_BODY_BOLD));
        invoiceInfoTable.addCell(createBorderedInnerCell("Invoice Date:", Element.ALIGN_LEFT, FONT_BODY));
        invoiceInfoTable.addCell(createBorderedInnerCell(invoice.getInvoiceDate().format(DateTimeFormatter.ofPattern("dd/MM/yyyy")), Element.ALIGN_RIGHT, FONT_BODY_BOLD));
        mainTable.addCell(invoiceInfoTable);

        document.add(mainTable);
    }

    private void addItemsTable(Document document, SalesInvoice invoice) throws DocumentException {
        PdfPTable table = new PdfPTable(new float[]{0.6f, 1f, 3f, 0.8f, 1f, 1f, 1f, 1f, 1.2f});
        table.setWidthPercentage(100);
        table.setHeaderRows(2);
        table.getDefaultCell().setBorderColor(COLOR_BORDER);

        table.addCell(createHeaderCell("Sr. No.", 2));
        table.addCell(createHeaderCell("HSN/SAC", 2));
        table.addCell(createHeaderCell("Item Description", 2));
        table.addCell(createHeaderCell("Purity", 2));
        table.addCell(createHeaderCell("Weight (g)", 1, 2));
        table.addCell(createHeaderCell("Rate", 2));
        table.addCell(createHeaderCell("Making", 2));
        table.addCell(createHeaderCell("Total", 2));
        table.addCell(createHeaderCell("Gross"));
        table.addCell(createHeaderCell("Net"));

        int serialNumber = 1;
        BigDecimal totalGrossWeight = BigDecimal.ZERO;
        BigDecimal totalNetWeight = BigDecimal.ZERO;

        for (SalesItem item : invoice.getSalesItems()) {
            table.addCell(createBodyCell(String.valueOf(serialNumber++), Element.ALIGN_CENTER));
            table.addCell(createBodyCell(item.getHsnCode(), Element.ALIGN_CENTER));
            table.addCell(createBodyCell(item.getItemName(), Element.ALIGN_LEFT));
            table.addCell(createBodyCell(item.getPurity(), Element.ALIGN_CENTER));
            table.addCell(createBodyCell(toBigDecimal(item.getGrossWeight()).setScale(3, RoundingMode.HALF_UP).toString(), Element.ALIGN_RIGHT));
            table.addCell(createBodyCell(toBigDecimal(item.getNetWeight()).setScale(3, RoundingMode.HALF_UP).toString(), Element.ALIGN_RIGHT));
            table.addCell(createBodyCell(formatNumber(item.getRatePerGram()), Element.ALIGN_RIGHT));
            table.addCell(createBodyCell(formatNumber(item.getMakingCharge()), Element.ALIGN_RIGHT));
            table.addCell(createBodyCell(formatNumber(item.getTotalPrice()), Element.ALIGN_RIGHT));

            totalGrossWeight = totalGrossWeight.add(toBigDecimal(item.getGrossWeight()));
            totalNetWeight = totalNetWeight.add(toBigDecimal(item.getNetWeight()));
        }

        PdfPCell totalWeightLabelCell = createBodyCell("Total Weight (g)", Element.ALIGN_RIGHT, FONT_BODY_BOLD);
        totalWeightLabelCell.setColspan(4);
        totalWeightLabelCell.setBorder(Rectangle.TOP);
        totalWeightLabelCell.setBorderColor(COLOR_PRIMARY_TEXT);
        table.addCell(totalWeightLabelCell);
        PdfPCell totalGrossCell = createBodyCell(totalGrossWeight.setScale(3, RoundingMode.HALF_UP).toString(), Element.ALIGN_RIGHT, FONT_BODY_BOLD);
        totalGrossCell.setBorder(Rectangle.TOP);
        totalGrossCell.setBorderColor(COLOR_PRIMARY_TEXT);
        table.addCell(totalGrossCell);
        PdfPCell totalNetCell = createBodyCell(totalNetWeight.setScale(3, RoundingMode.HALF_UP).toString(), Element.ALIGN_RIGHT, FONT_BODY_BOLD);
        totalNetCell.setBorder(Rectangle.TOP);
        totalNetCell.setBorderColor(COLOR_PRIMARY_TEXT);
        table.addCell(totalNetCell);
        PdfPCell emptyFooterCell = createBodyCell("", Element.ALIGN_LEFT);
        emptyFooterCell.setColspan(3);
        emptyFooterCell.setBorder(Rectangle.TOP);
        emptyFooterCell.setBorderColor(COLOR_PRIMARY_TEXT);
        table.addCell(emptyFooterCell);

        document.add(table);
    }

    private void addFooter(Document document, SalesInvoice invoice, BankDetails bankDetail) throws DocumentException, IOException {
        PdfPTable mainFooterTable = new PdfPTable(new float[]{6, 4});
        mainFooterTable.setWidthPercentage(100);
        mainFooterTable.setSpacingBefore(10);

        PdfPCell leftCell = new PdfPCell();
        leftCell.setBorder(Rectangle.NO_BORDER);
        leftCell.setPaddingRight(10);

        long totalAmountInLong = invoice.getNetAmount() != null ? invoice.getNetAmount().longValue() : 0L;
        Paragraph amountInWords = new Paragraph("Invoice Amount (In Words): ", FONT_BODY);
        amountInWords.add(new Chunk(NumberToWordsConverter.convert(totalAmountInLong) + " Only.", FONT_BODY_BOLD));
        leftCell.addElement(amountInWords);
        leftCell.addElement(Chunk.NEWLINE);

        if (bankDetail != null) {
            PdfPTable bankAndQrTable = new PdfPTable(new float[]{3.5f, 1.5f});
            bankAndQrTable.setWidthPercentage(100);

            PdfPTable bankTable = new PdfPTable(new float[]{1.2f, 2.3f});
            bankTable.setWidthPercentage(100);
            bankTable.addCell(createBorderedInnerCell("Bank Details:", Element.ALIGN_LEFT, FONT_BODY_BOLD, 2));
            bankTable.addCell(createBorderedInnerCell("A/c Name:", Element.ALIGN_LEFT, FONT_BODY));
            bankTable.addCell(createBorderedInnerCell(bankDetail.getAccountName(), Element.ALIGN_LEFT, FONT_BODY_BOLD));
            bankTable.addCell(createBorderedInnerCell("Bank:", Element.ALIGN_LEFT, FONT_BODY));
            bankTable.addCell(createBorderedInnerCell(bankDetail.getBankName(), Element.ALIGN_LEFT, FONT_BODY_BOLD));
            bankTable.addCell(createBorderedInnerCell("A/c No:", Element.ALIGN_LEFT, FONT_BODY));
            bankTable.addCell(createBorderedInnerCell(bankDetail.getAccountNumber(), Element.ALIGN_LEFT, FONT_BODY_BOLD));
            bankTable.addCell(createBorderedInnerCell("IFSC:", Element.ALIGN_LEFT, FONT_BODY));
            bankTable.addCell(createBorderedInnerCell(bankDetail.getIfscCode(), Element.ALIGN_LEFT, FONT_BODY_BOLD));
            bankAndQrTable.addCell(bankTable);

            PdfPCell qrCell = new PdfPCell();
            qrCell.setBorder(Rectangle.NO_BORDER);
            qrCell.setHorizontalAlignment(Element.ALIGN_CENTER);
            qrCell.setVerticalAlignment(Element.ALIGN_MIDDLE);
            if (bankDetail.getQrCodePath() != null && !bankDetail.getQrCodePath().isEmpty()) {
                try {
                    String fullPath = Paths.get(fileStoragePath, bankDetail.getQrCodePath()).toString();
                    Image qrCodeImage = Image.getInstance(fullPath);
                    qrCodeImage.scaleToFit(75, 75);
                    qrCell.addElement(qrCodeImage);
                } catch (Exception e) {
                    logger.error("Could not load QR code from path: {}", Paths.get(fileStoragePath, bankDetail.getQrCodePath()), e);
                    qrCell.addElement(new Phrase("QR N/A", FONT_BODY));
                }
            }
            bankAndQrTable.addCell(qrCell);
            leftCell.addElement(bankAndQrTable);
        } else {
            leftCell.addElement(new Paragraph("Bank details not available.", FONT_BODY));
        }

        leftCell.addElement(Chunk.NEWLINE);
        leftCell.addElement(new Phrase("Terms & Conditions:", FONT_BODY_BOLD));
        leftCell.addElement(new Phrase("1. E.&O.E. (Errors and Omissions Excepted).", FONT_TERMS));
        leftCell.addElement(new Phrase("2. GST amount is not refundable in case of exchange or return.", FONT_TERMS));
        mainFooterTable.addCell(leftCell);

        BigDecimal netAmount = invoice.getNetAmount() != null ? invoice.getNetAmount() : BigDecimal.ZERO;
        BigDecimal gstPercent = invoice.getGstPercent() != null ? invoice.getGstPercent() : BigDecimal.ZERO;
        BigDecimal gstAmount = invoice.getGstAmount() != null ? invoice.getGstAmount() : BigDecimal.ZERO;
        BigDecimal halfGstPercent = gstPercent.divide(TWO, 2, RoundingMode.HALF_UP);
        BigDecimal halfGstAmount = gstAmount.divide(TWO, 2, RoundingMode.HALF_UP);

        PdfPTable totalsTable = new PdfPTable(new float[]{2, 1.5f});
        totalsTable.setWidthPercentage(100);
        totalsTable.addCell(createTotalsCell("Subtotal", FONT_BODY, Element.ALIGN_RIGHT));
        totalsTable.addCell(createTotalsCell(formatNumber(invoice.getTotalAmount()), FONT_BODY_BOLD, Element.ALIGN_RIGHT));
        totalsTable.addCell(createTotalsCell("Discount", FONT_BODY, Element.ALIGN_RIGHT));
        totalsTable.addCell(createTotalsCell(formatNumber(invoice.getDiscount()), FONT_BODY_BOLD, Element.ALIGN_RIGHT));
        totalsTable.addCell(createTotalsCell("CGST @ " + halfGstPercent + "%", FONT_BODY, Element.ALIGN_RIGHT));
        totalsTable.addCell(createTotalsCell(formatNumber(halfGstAmount), FONT_BODY_BOLD, Element.ALIGN_RIGHT));
        totalsTable.addCell(createTotalsCell("SGST @ " + halfGstPercent + "%", FONT_BODY, Element.ALIGN_RIGHT));
        totalsTable.addCell(createTotalsCell(formatNumber(halfGstAmount), FONT_BODY_BOLD, Element.ALIGN_RIGHT));
        totalsTable.addCell(createTotalsCell("Round Off", FONT_BODY, Element.ALIGN_RIGHT));
        totalsTable.addCell(createTotalsCell(formatNumber(invoice.getRoundOff()), FONT_BODY_BOLD, Element.ALIGN_RIGHT));
        totalsTable.addCell(createTotalsCell("Grand Total", FONT_BODY_BOLD, Element.ALIGN_RIGHT, COLOR_GRAND_TOTAL_BG));
        totalsTable.addCell(createTotalsCell(formatNumber(netAmount), FONT_BODY_BOLD, Element.ALIGN_RIGHT, COLOR_GRAND_TOTAL_BG));
        totalsTable.addCell(createTotalsCell("Amount Paid", FONT_BODY_BOLD, Element.ALIGN_RIGHT, COLOR_GRAND_TOTAL_BG));
        totalsTable.addCell(createTotalsCell(formatNumber(netAmount), FONT_BODY_BOLD, Element.ALIGN_RIGHT, COLOR_GRAND_TOTAL_BG));
        totalsTable.addCell(createTotalsCell("Balance Due", FONT_BODY_BOLD, Element.ALIGN_RIGHT, COLOR_GRAND_TOTAL_BG));
        totalsTable.addCell(createTotalsCell("0.00", FONT_BODY_BOLD, Element.ALIGN_RIGHT, COLOR_GRAND_TOTAL_BG));
        PdfPCell totalsContainer = new PdfPCell(totalsTable);
        totalsContainer.setBorder(Rectangle.BOX);
        totalsContainer.setBorderColor(COLOR_BORDER);
        mainFooterTable.addCell(totalsContainer);
        document.add(mainFooterTable);

        PdfPTable signatureTable = new PdfPTable(2);
        signatureTable.setWidthPercentage(100);
        signatureTable.setSpacingBefore(50);
        PdfPCell customerSignCell = new PdfPCell(new Phrase("Customer Signature", FONT_BODY_BOLD));
        customerSignCell.setBorder(Rectangle.TOP);
        customerSignCell.setBorderColor(COLOR_PRIMARY_TEXT);
        customerSignCell.setHorizontalAlignment(Element.ALIGN_CENTER);
        customerSignCell.setPaddingTop(5);
        signatureTable.addCell(customerSignCell);
        PdfPCell authSignCell = new PdfPCell();
        authSignCell.setHorizontalAlignment(Element.ALIGN_CENTER);
        authSignCell.setBorder(Rectangle.TOP);
        authSignCell.setBorderColor(COLOR_PRIMARY_TEXT);
        authSignCell.setPaddingTop(5);
        authSignCell.addElement(new Phrase("For " + COMPANY_NAME, FONT_BODY_BOLD));
        authSignCell.addElement(new Phrase("Authorised Signatory", FONT_TERMS));
        signatureTable.addCell(authSignCell);
        document.add(signatureTable);
    }

    private PdfPCell createHeaderCell(String content) { return createHeaderCell(content, 1, 1); }
    private PdfPCell createHeaderCell(String content, int rowspan) { return createHeaderCell(content, rowspan, 1); }
    private PdfPCell createHeaderCell(String content, int rowspan, int colspan) {
        PdfPCell cell = new PdfPCell(new Phrase(content, FONT_TABLE_HEADER));
        cell.setHorizontalAlignment(Element.ALIGN_CENTER);
        cell.setVerticalAlignment(Element.ALIGN_MIDDLE);
        cell.setBackgroundColor(COLOR_TABLE_HEADER_BG);
        cell.setBorderColor(COLOR_BORDER);
        cell.setRowspan(rowspan);
        cell.setColspan(colspan);
        cell.setPadding(5);
        return cell;
    }

    private PdfPCell createBodyCell(String content, int alignment) { return createBodyCell(content, alignment, FONT_BODY); }
    private PdfPCell createBodyCell(String content, int alignment, Font font) {
        PdfPCell cell = new PdfPCell(new Phrase(content, font));
        cell.setHorizontalAlignment(alignment);
        cell.setVerticalAlignment(Element.ALIGN_MIDDLE);
        cell.setBorderColor(COLOR_BORDER);
        cell.setPadding(4);
        return cell;
    }

    private PdfPCell createTotalsCell(String content, Font font, int alignment, Color bgColor) {
        PdfPCell cell = createTotalsCell(content, font, alignment);
        cell.setBackgroundColor(bgColor);
        cell.setPadding(6);
        return cell;
    }

    private PdfPCell createTotalsCell(String content, Font font, int alignment) {
        PdfPCell cell = new PdfPCell(new Phrase(content, font));
        cell.setHorizontalAlignment(alignment);
        cell.setBorder(Rectangle.NO_BORDER);
        cell.setPadding(4);
        return cell;
    }

    private PdfPCell createInnerCell(String content, int alignment, Font font) { return createInnerCell(content, alignment, font, 1); }
    private PdfPCell createInnerCell(String content, int alignment, Font font, int colspan) {
        PdfPCell cell = new PdfPCell(new Phrase(content, font));
        cell.setHorizontalAlignment(alignment);
        cell.setVerticalAlignment(Element.ALIGN_MIDDLE);
        cell.setColspan(colspan);
        cell.setPadding(3);
        cell.setBorder(Rectangle.NO_BORDER);
        return cell;
    }

    private PdfPCell createBorderedInnerCell(String content, int alignment, Font font) { return createBorderedInnerCell(content, alignment, font, 1); }
    private PdfPCell createBorderedInnerCell(String content, int alignment, Font font, int colspan) {
        PdfPCell cell = new PdfPCell(new Phrase(content, font));
        cell.setHorizontalAlignment(alignment);
        cell.setVerticalAlignment(Element.ALIGN_MIDDLE);
        cell.setColspan(colspan);
        cell.setPadding(4);
        cell.setBorder(Rectangle.BOX);
        cell.setBorderColor(COLOR_BORDER);
        return cell;
    }

    private static class WatermarkPageEvent extends PdfPageEventHelper {
        public void onEndPage(PdfWriter writer, Document document) {
            try {
                Font watermarkFont = FontFactory.getFont(FontFactory.HELVETICA, 70, Font.BOLD, new Color(0, 0, 0, 8));
                Phrase watermark = new Phrase(COMPANY_NAME, watermarkFont);
                ColumnText.showTextAligned(writer.getDirectContentUnder(), Element.ALIGN_CENTER, watermark,
                        (document.right() + document.left()) / 2,
                        (document.top() + document.bottom()) / 2, 45);
            } catch (Exception e) {
                logger.error("Error adding watermark to PDF page.", e);
            }
        }
    }

    public static class NumberToWordsConverter {
        private static final String[] units = {"", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten", "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"};
        private static final String[] tens = {"", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"};

        public static String convert(final long n) {
            if (n < 0) return "Minus " + convert(-n);
            if (n < 20) return units[(int) n];
            if (n < 100) return tens[(int) (n / 10)] + ((n % 10 != 0) ? " " : "") + units[(int) (n % 10)];
            if (n < 1000) return units[(int) (n / 100)] + " Hundred" + ((n % 100 != 0) ? " " : "") + convert(n % 100);
            if (n < 100000) return convert(n / 1000) + " Thousand" + ((n % 1000 != 0) ? " " : "") + convert(n % 1000);
            if (n < 10000000) return convert(n / 100000) + " Lakh" + ((n % 100000 != 0) ? " " : "") + convert(n % 100000);
            return convert(n / 10000000) + " Crore" + ((n % 10000000 != 0) ? " " : "") + convert(n % 10000000);
        }
    }
}
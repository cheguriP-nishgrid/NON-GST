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

    private static final Color COLOR_PRIMARY_TEXT = new Color(34, 34, 34);
    private static final Color COLOR_BORDER = new Color(200, 200, 200);
    private static final Color COLOR_TABLE_HEADER_BG = new Color(240, 240, 240);
    private static final Color COLOR_TOTALS_BG = new Color(230, 230, 230);


    private static final Font FONT_TITLE = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 20, COLOR_PRIMARY_TEXT);
    private static final Font FONT_SUBTITLE = FontFactory.getFont(FontFactory.HELVETICA, 8, Color.GRAY);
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
            writer.setPageEvent(new Watermark());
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
        PdfPTable headerTable = new PdfPTable(1);
        headerTable.setWidthPercentage(100);
        headerTable.getDefaultCell().setBorder(Rectangle.NO_BORDER);
        headerTable.setSpacingAfter(10);

        PdfPCell logoCell = new PdfPCell(new Phrase("", FontFactory.getFont(FontFactory.TIMES_BOLD, 30, COLOR_PRIMARY_TEXT)));
        logoCell.setHorizontalAlignment(Element.ALIGN_CENTER);
        logoCell.setBorder(Rectangle.NO_BORDER);
        headerTable.addCell(logoCell);


        Color maroonColor = new Color(128, 0, 0);


        Font FONT_TITLE_MAROON = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 20, maroonColor);

        // 3. Use the new maroon font for the title
        PdfPCell titleCell = new PdfPCell(new Phrase("HARIPRIYA JEWELLERS", FONT_TITLE_MAROON));
        titleCell.setHorizontalAlignment(Element.ALIGN_CENTER);
        titleCell.setBorder(Rectangle.NO_BORDER);
        titleCell.setPaddingBottom(2);
        headerTable.addCell(titleCell);

        PdfPCell subtitleCell = new PdfPCell(new Phrase("DIAMOND | GOLD | PLATINUM | SILVER", FONT_SUBTITLE));
        subtitleCell.setHorizontalAlignment(Element.ALIGN_CENTER);
        subtitleCell.setBorder(Rectangle.NO_BORDER);
        subtitleCell.setPaddingBottom(5);
        headerTable.addCell(subtitleCell);

        document.add(headerTable);
    }
    private void addCustomerAndInvoiceDetails(Document document, SalesInvoice invoice) throws DocumentException {
        PdfPTable mainTable = new PdfPTable(new float[]{6, 4});
        mainTable.setWidthPercentage(100);
        mainTable.getDefaultCell().setBorder(Rectangle.NO_BORDER);
        mainTable.setSpacingAfter(10);

        // --- Purchaser's Details Table View ---
        PdfPCell customerCell = new PdfPCell();
        customerCell.setBorder(Rectangle.BOX);
        customerCell.setBorderColor(COLOR_BORDER);

        PdfPTable customerInfoTable = new PdfPTable(new float[]{1.5f, 4.5f});
        customerInfoTable.setWidthPercentage(100);

        customerInfoTable.addCell(createInnerCell("Purchaser's Name and Address:", Element.ALIGN_LEFT, FONT_BODY_BOLD, 2));
        Customer customer = invoice.getCustomer();
        if (customer != null) {
            customerInfoTable.addCell(createInnerCell(customer.getName(), Element.ALIGN_LEFT, FONT_BODY_BOLD, 2));
            customerInfoTable.addCell(createInnerCell(customer.getAddress() != null ? customer.getAddress() : "AKHARAGHAT", Element.ALIGN_LEFT, FONT_BODY, 2));
            customerInfoTable.addCell(createInnerCell("Ph:", Element.ALIGN_LEFT, FONT_BODY));
            customerInfoTable.addCell(createInnerCell(customer.getMobile(), Element.ALIGN_LEFT, FONT_BODY_BOLD));
        }
        String gstin = customer != null && customer.getGstin() != null ? customer.getGstin() : "10AQJPK4071A1ZJ";
        customerInfoTable.addCell(createInnerCell("State:", Element.ALIGN_LEFT, FONT_BODY));
        customerInfoTable.addCell(createInnerCell("Bihar (Code: 10)", Element.ALIGN_LEFT, FONT_BODY_BOLD));
        customerInfoTable.addCell(createInnerCell("GSTIN:", Element.ALIGN_LEFT, FONT_BODY));
        customerInfoTable.addCell(createInnerCell(gstin, Element.ALIGN_LEFT, FONT_BODY_BOLD));
        customerCell.addElement(customerInfoTable);
        mainTable.addCell(customerCell);

        // --- Retail Invoice Details Table View ---
        PdfPTable invoiceInfoTable = new PdfPTable(2);
        invoiceInfoTable.setWidthPercentage(100);

        PdfPCell retailInvoiceTitle = createInnerCell("RETAIL INVOICE", Element.ALIGN_CENTER, FONT_BODY_BOLD, 2);
        retailInvoiceTitle.setBackgroundColor(COLOR_TABLE_HEADER_BG);
        retailInvoiceTitle.setPadding(4);
        invoiceInfoTable.addCell(retailInvoiceTitle);

        invoiceInfoTable.addCell(createInnerCell("INVOICE No.:", Element.ALIGN_LEFT, FONT_BODY));
        invoiceInfoTable.addCell(createInnerCell(String.valueOf(invoice.getInvoiceNo()), Element.ALIGN_LEFT, FONT_BODY_BOLD));
        invoiceInfoTable.addCell(createInnerCell("INVOICE Date:", Element.ALIGN_LEFT, FONT_BODY));
        invoiceInfoTable.addCell(createInnerCell(invoice.getInvoiceDate().format(DateTimeFormatter.ofPattern("dd/MM/yyyy")), Element.ALIGN_LEFT, FONT_BODY_BOLD));
        invoiceInfoTable.addCell(createInnerCell("Gold Rate / Gm:", Element.ALIGN_LEFT, FONT_BODY, 2));
        invoiceInfoTable.addCell(createInnerCell("24K:9664.00 22K:9090.00 18K:8198.00", Element.ALIGN_LEFT, FONT_BODY_BOLD, 2));
        invoiceInfoTable.addCell(createInnerCell("Silver Rate / Gm:", Element.ALIGN_LEFT, FONT_BODY));
        invoiceInfoTable.addCell(createInnerCell("100.50", Element.ALIGN_LEFT, FONT_BODY_BOLD));

        PdfPCell invoiceInfoContainer = new PdfPCell(invoiceInfoTable);
        invoiceInfoContainer.setBorder(Rectangle.BOX);
        invoiceInfoContainer.setBorderColor(COLOR_BORDER);
        mainTable.addCell(invoiceInfoContainer);

        document.add(mainTable);
    }

    private void addItemsTable(Document document, SalesInvoice invoice) throws DocumentException {
        PdfPTable table = new PdfPTable(new float[]{0.5f, 0.8f, 2.5f, 0.8f, 0.8f, 0.8f, 0.8f, 0.8f, 0.8f, 0.8f, 0.8f, 1f});
        table.setWidthPercentage(100);
        table.setHeaderRows(2);
        table.getDefaultCell().setBorderColor(COLOR_BORDER);

        table.addCell(createHeaderCell("SNo", 2));
        table.addCell(createHeaderCell("HSN", 2));
        table.addCell(createHeaderCell("Item Description", 2));
        table.addCell(createHeaderCell("Purity", 2));
        table.addCell(createHeaderCell("Mrp", 2));
        table.addCell(createHeaderCell("Weight in Gms", 1, 2));
        table.addCell(createHeaderCell("Rate /Unit", 2));
        table.addCell(createHeaderCell("V.Add /Unit", 2));
        table.addCell(createHeaderCell("Scheme Dis %", 2));
        table.addCell(createHeaderCell("Amt", 2));
        table.addCell(createHeaderCell("Total", 2));
        table.addCell(createHeaderCell("Gross"));
        table.addCell(createHeaderCell("Net"));

        int sno = 1;
        BigDecimal totalGrossWeight = BigDecimal.ZERO;
        BigDecimal totalNetWeight = BigDecimal.ZERO;

        for (SalesItem item : invoice.getSalesItems()) {
            table.addCell(createBodyCell(String.valueOf(sno++), Element.ALIGN_CENTER));
            table.addCell(createBodyCell(item.getHsnCode(), Element.ALIGN_CENTER));
            table.addCell(createBodyCell(item.getItemName(), Element.ALIGN_LEFT));
            table.addCell(createBodyCell(item.getPurity(), Element.ALIGN_CENTER));
            table.addCell(createBodyCell(formatNumber(item.getTotalPrice()), Element.ALIGN_RIGHT)); // Placeholder for MRP
            table.addCell(createBodyCell(toBigDecimal(item.getGrossWeight()).setScale(3, RoundingMode.HALF_UP).toString(), Element.ALIGN_RIGHT));
            table.addCell(createBodyCell(toBigDecimal(item.getNetWeight()).setScale(3, RoundingMode.HALF_UP).toString(), Element.ALIGN_RIGHT));
            table.addCell(createBodyCell(formatNumber(item.getRatePerGram()), Element.ALIGN_RIGHT));
            table.addCell(createBodyCell(formatNumber(item.getMakingCharge()), Element.ALIGN_RIGHT));
            table.addCell(createBodyCell(formatNumber(item.getDiscountPercent()), Element.ALIGN_RIGHT));
            table.addCell(createBodyCell(formatNumber(item.getSubTotal()), Element.ALIGN_RIGHT));
            table.addCell(createBodyCell(formatNumber(item.getTotalPrice()), Element.ALIGN_RIGHT));

            totalGrossWeight = totalGrossWeight.add(toBigDecimal(item.getGrossWeight()));
            totalNetWeight = totalNetWeight.add(toBigDecimal(item.getNetWeight()));
        }

        PdfPCell totalGrossCell = createBodyCell(totalGrossWeight.setScale(3, RoundingMode.HALF_UP).toString(), Element.ALIGN_RIGHT, FONT_BODY_BOLD);
        totalGrossCell.setColspan(6);
        totalGrossCell.setBorder(Rectangle.TOP);
        table.addCell(totalGrossCell);

        PdfPCell totalNetCell = createBodyCell(totalNetWeight.setScale(3, RoundingMode.HALF_UP).toString(), Element.ALIGN_RIGHT, FONT_BODY_BOLD);
        totalNetCell.setBorder(Rectangle.TOP);
        table.addCell(totalNetCell);

        PdfPCell emptyFooterCell = createBodyCell("", Element.ALIGN_LEFT);
        emptyFooterCell.setColspan(5);
        emptyFooterCell.setBorder(Rectangle.TOP);
        table.addCell(emptyFooterCell);

        document.add(table);
    }

    private void addFooter(Document document, SalesInvoice invoice, BankDetails bankDetail) throws DocumentException, IOException {
        PdfPTable mainFooterTable = new PdfPTable(new float[]{6, 4});
        mainFooterTable.setWidthPercentage(100);
        mainFooterTable.getDefaultCell().setBorder(Rectangle.NO_BORDER);
        mainFooterTable.setSpacingBefore(5);

        // --- Left side: Amount in words, Bank Details, QR Code, Terms ---
        PdfPCell leftCell = new PdfPCell();
        leftCell.setBorder(Rectangle.NO_BORDER);
        leftCell.setPadding(0);

        long totalAmountInLong = invoice.getNetAmount() != null ? invoice.getNetAmount().longValue() : 0L;
        leftCell.addElement(new Paragraph(NumberToWordsConverter.convert(totalAmountInLong) + " Only.", FONT_BODY_BOLD));
        leftCell.addElement(Chunk.NEWLINE);

        if(bankDetail != null) {
            PdfPTable bankAndQrTable = new PdfPTable(new float[]{3.5f, 1.5f});
            bankAndQrTable.setWidthPercentage(100);
            bankAndQrTable.getDefaultCell().setBorder(Rectangle.NO_BORDER);

            // Bank Details Table View
            PdfPTable bankTable = new PdfPTable(new float[]{1.2f, 2.3f});
            bankTable.setWidthPercentage(100);
            bankTable.addCell(createInnerCell("Bank Details:", Element.ALIGN_LEFT, FONT_BODY_BOLD, 2));
            bankTable.addCell(createInnerCell("A/c Name:", Element.ALIGN_LEFT, FONT_BODY));
            bankTable.addCell(createInnerCell(bankDetail.getAccountName(), Element.ALIGN_LEFT, FONT_BODY_BOLD));
            bankTable.addCell(createInnerCell("Bank Name:", Element.ALIGN_LEFT, FONT_BODY));
            bankTable.addCell(createInnerCell(bankDetail.getBankName(), Element.ALIGN_LEFT, FONT_BODY_BOLD));
            bankTable.addCell(createInnerCell("A/c No:", Element.ALIGN_LEFT, FONT_BODY));
            bankTable.addCell(createInnerCell(bankDetail.getAccountNumber(), Element.ALIGN_LEFT, FONT_BODY_BOLD));
            bankTable.addCell(createInnerCell("IFSC:", Element.ALIGN_LEFT, FONT_BODY));
            bankTable.addCell(createInnerCell(bankDetail.getIfscCode(), Element.ALIGN_LEFT, FONT_BODY_BOLD));
            bankAndQrTable.addCell(new PdfPCell(bankTable));

            // QR Code Cell
            PdfPCell qrCell = new PdfPCell();
            qrCell.setBorder(Rectangle.NO_BORDER);
            qrCell.setHorizontalAlignment(Element.ALIGN_CENTER);
            if (bankDetail.getQrCodePath() != null && !bankDetail.getQrCodePath().isEmpty()) {
                try {
                    Image qrCodeImage = Image.getInstance(fileStoragePath + bankDetail.getQrCodePath());
                    qrCodeImage.scaleToFit(70, 70);
                    qrCell.addElement(qrCodeImage);
                } catch (Exception e) {
                    logger.error("Could not load QR code from path: {}", fileStoragePath + bankDetail.getQrCodePath(), e);
                    qrCell.addElement(new Phrase("QR N/A", FONT_BODY));
                }
            }
            bankAndQrTable.addCell(qrCell);
            leftCell.addElement(bankAndQrTable);
        }

        leftCell.addElement(Chunk.NEWLINE);
        leftCell.addElement(new Phrase("Terms & Conditions:", FONT_BODY_BOLD));
        leftCell.addElement(new Phrase("1. E.&O.E.", FONT_BODY));
        leftCell.addElement(new Phrase("2. GST Amount is not refundable in case of exchange or return.", FONT_BODY));
        mainFooterTable.addCell(leftCell);

        // --- Right side: Totals Table View ---
        PdfPTable totalsTable = new PdfPTable(new float[]{2, 1.5f});
        totalsTable.setWidthPercentage(100);

        BigDecimal netAmount = BigDecimal.valueOf(invoice.getNetAmount() != null ? invoice.getNetAmount() : 0.0);
        BigDecimal roundOff = BigDecimal.valueOf(invoice.getRoundOff() != null ? invoice.getRoundOff() : 0.0);
        BigDecimal totalAmountWithTax = netAmount.subtract(roundOff);
        BigDecimal gstPercent = toBigDecimal(invoice.getGstPercent());
        BigDecimal gstAmount = toBigDecimal(invoice.getGstAmount());
        BigDecimal halfGstPercent = gstPercent.divide(TWO, 2, RoundingMode.HALF_UP);
        BigDecimal halfGstAmount = gstAmount.divide(TWO, 2, RoundingMode.HALF_UP);

        totalsTable.addCell(createTotalsCell("Total Amt.", FONT_BODY, Element.ALIGN_RIGHT));
        totalsTable.addCell(createTotalsCell(formatNumber(invoice.getTotalAmount()), FONT_BODY_BOLD, Element.ALIGN_RIGHT));
        totalsTable.addCell(createTotalsCell("Total Discount", FONT_BODY, Element.ALIGN_RIGHT));
        totalsTable.addCell(createTotalsCell(formatNumber(invoice.getDiscount()), FONT_BODY_BOLD, Element.ALIGN_RIGHT));
        totalsTable.addCell(createTotalsCell("CGST " + halfGstPercent + "%", FONT_BODY, Element.ALIGN_RIGHT));
        totalsTable.addCell(createTotalsCell(formatNumber(halfGstAmount), FONT_BODY_BOLD, Element.ALIGN_RIGHT));
        totalsTable.addCell(createTotalsCell("SGST " + halfGstPercent + "%", FONT_BODY, Element.ALIGN_RIGHT));
        totalsTable.addCell(createTotalsCell(formatNumber(halfGstAmount), FONT_BODY_BOLD, Element.ALIGN_RIGHT));
        totalsTable.addCell(createTotalsCell("ROUND OFF", FONT_BODY, Element.ALIGN_RIGHT));
        totalsTable.addCell(createTotalsCell(formatNumber(invoice.getRoundOff()), FONT_BODY_BOLD, Element.ALIGN_RIGHT));
        totalsTable.addCell(createTotalsCell("Total Amt. With Tax", FONT_BODY, Element.ALIGN_RIGHT));
        totalsTable.addCell(createTotalsCell(formatNumber(totalAmountWithTax), FONT_BODY_BOLD, Element.ALIGN_RIGHT));

        // Final Totals with background
        totalsTable.addCell(createTotalsCell("RECEIPT UPI HDFC", FONT_BODY_BOLD, Element.ALIGN_RIGHT, COLOR_TOTALS_BG));
        totalsTable.addCell(createTotalsCell(formatNumber(invoice.getNetAmount()), FONT_BODY_BOLD, Element.ALIGN_RIGHT, COLOR_TOTALS_BG));
        totalsTable.addCell(createTotalsCell("Balance Amount", FONT_BODY_BOLD, Element.ALIGN_RIGHT, COLOR_TOTALS_BG));
        totalsTable.addCell(createTotalsCell("NIL", FONT_BODY_BOLD, Element.ALIGN_RIGHT, COLOR_TOTALS_BG));

        PdfPCell totalsContainer = new PdfPCell(totalsTable);
        totalsContainer.setBorder(Rectangle.BOX);
        totalsContainer.setBorderColor(COLOR_BORDER);
        mainFooterTable.addCell(totalsContainer);
        document.add(mainFooterTable);

        // --- Signature and Company GSTIN ---
        PdfPTable signatureTable = new PdfPTable(2);
        signatureTable.setWidthPercentage(100);
        signatureTable.setSpacingBefore(40);
        signatureTable.getDefaultCell().setBorder(Rectangle.NO_BORDER);

        PdfPCell customerSignCell = new PdfPCell(new Phrase("CUSTOMER SIGNATURE", FONT_BODY_BOLD));
        customerSignCell.setBorder(Rectangle.TOP);
        customerSignCell.setBorderColor(COLOR_BORDER);
        customerSignCell.setHorizontalAlignment(Element.ALIGN_CENTER);
        customerSignCell.setPaddingTop(5);
        signatureTable.addCell(customerSignCell);

        PdfPCell authSignCell = new PdfPCell();
        authSignCell.setBorder(Rectangle.TOP);
        authSignCell.setBorderColor(COLOR_BORDER);
        authSignCell.setHorizontalAlignment(Element.ALIGN_CENTER);
        authSignCell.setPaddingTop(5);
        authSignCell.addElement(new Phrase("FOR M/S - HARIPRIYA JEWELLERS", FONT_BODY_BOLD));
        authSignCell.addElement(new Phrase("GSTIN: YOUR_COMPANY_GSTIN_HERE", FONT_BODY)); // Add company GSTIN here
        signatureTable.addCell(authSignCell);

        document.add(signatureTable);
    }

    private PdfPCell createHeaderCell(String content) {
        return createHeaderCell(content, 1, 1);
    }

    // *** THIS IS THE NEW, CORRECTED METHOD ***
    private PdfPCell createHeaderCell(String content, int rowspan) {
        return createHeaderCell(content, rowspan, 1);
    }
    // *****************************************

    private PdfPCell createHeaderCell(String content, int rowspan, int colspan) {
        PdfPCell cell = new PdfPCell(new Phrase(content, FONT_TABLE_HEADER));
        cell.setHorizontalAlignment(Element.ALIGN_CENTER);
        cell.setVerticalAlignment(Element.ALIGN_MIDDLE);
        cell.setBackgroundColor(COLOR_TABLE_HEADER_BG);
        cell.setBorderColor(COLOR_BORDER);
        cell.setRowspan(rowspan);
        cell.setColspan(colspan);
        cell.setPadding(4);
        return cell;
    }

    private PdfPCell createBodyCell(String content, int alignment) {
        return createBodyCell(content, alignment, FONT_BODY);
    }

    private PdfPCell createBodyCell(String content, int alignment, Font font) {
        PdfPCell cell = new PdfPCell(new Phrase(content, font));
        cell.setHorizontalAlignment(alignment);
        cell.setVerticalAlignment(Element.ALIGN_MIDDLE);
        cell.setBorderColor(COLOR_BORDER);
        cell.setPadding(4);
        return cell;
    }

    private PdfPCell createTotalsCell(String content, Font font, int alignment, Color bgColor) {
        PdfPCell cell = createTotalsCell(content, font, alignment, 1);
        cell.setBackgroundColor(bgColor);
        cell.setPaddingTop(5);
        cell.setPaddingBottom(5);
        return cell;
    }

    private PdfPCell createTotalsCell(String content, Font font, int alignment) {
        return createTotalsCell(content, font, alignment, 1);
    }

    private PdfPCell createTotalsCell(String content, Font font, int alignment, int colspan) {
        PdfPCell cell = new PdfPCell(new Phrase(content, font));
        cell.setHorizontalAlignment(alignment);
        cell.setBorder(Rectangle.NO_BORDER);
        cell.setPaddingBottom(4);
        cell.setColspan(colspan);
        return cell;
    }

    private PdfPCell createInnerCell(String content, int alignment, Font font) {
        return createInnerCell(content, alignment, font, 1);
    }

    private PdfPCell createInnerCell(String content, int alignment, Font font, int colspan) {
        PdfPCell cell = new PdfPCell(new Phrase(content, font));
        cell.setHorizontalAlignment(alignment);
        cell.setVerticalAlignment(Element.ALIGN_MIDDLE);
        cell.setColspan(colspan);
        cell.setPadding(3);
        cell.setBorder(Rectangle.NO_BORDER);
        return cell;
    }

    private static class Watermark extends PdfPageEventHelper {
        public void onEndPage(PdfWriter writer, Document document) {
            try {
                Font watermarkFont = FontFactory.getFont(FontFactory.HELVETICA, 60, Font.BOLD, new Color(0, 0, 0, 8));
                Phrase watermark = new Phrase("HARIPRIYA JEWELLERS", watermarkFont);
                ColumnText.showTextAligned(writer.getDirectContentUnder(), Element.ALIGN_CENTER, watermark,
                        (document.right() + document.left()) / 2,
                        (document.top() + document.bottom()) / 2, 45);
            } catch (Exception e) {
                logger.error("Error adding watermark", e);
            }
        }
    }

    public static class NumberToWordsConverter {
        private static final String[] units = {
                "", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten",
                "Eleven", "Twelve", "Thirteen", "Fourteen", "Fifteen", "Sixteen", "Seventeen", "Eighteen", "Nineteen"
        };
        private static final String[] tens = {
                "", "", "Twenty", "Thirty", "Forty", "Fifty", "Sixty", "Seventy", "Eighty", "Ninety"
        };

        public static String convert(final long n) {
            if (n < 0) {
                return "Minus " + convert(-n);
            }
            if (n < 20) {
                return units[(int) n];
            }
            if (n < 100) {
                return tens[(int) (n / 10)] + ((n % 10 != 0) ? " " : "") + units[(int) (n % 10)];
            }
            if (n < 1000) {
                return units[(int) (n / 100)] + " Hundred" + ((n % 100 != 0) ? " " : "") + convert(n % 100);
            }
            if (n < 100000) {
                return convert(n / 1000) + " Thousand" + ((n % 1000 != 0) ? " " : "") + convert(n % 1000);
            }
            if (n < 10000000) {
                return convert(n / 100000) + " Lakh" + ((n % 100000 != 0) ? " " : "") + convert(n % 100000);
            }
            return convert(n / 10000000) + " Crore" + ((n % 10000000 != 0) ? " " : "") + convert(n % 10000000);
        }
    }
}
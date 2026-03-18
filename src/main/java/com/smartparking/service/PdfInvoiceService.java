package com.smartparking.service;

import com.lowagie.text.Document;
import com.lowagie.text.DocumentException;
import com.lowagie.text.Font;
import com.lowagie.text.FontFactory;
import com.lowagie.text.PageSize;
import com.lowagie.text.Paragraph;
import com.lowagie.text.Phrase;
import com.lowagie.text.Rectangle;
import com.lowagie.text.pdf.PdfPCell;
import com.lowagie.text.pdf.PdfPTable;
import com.lowagie.text.pdf.PdfWriter;
import com.smartparking.entity.Booking;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.stereotype.Service;

import java.awt.Color;
import java.io.IOException;
import java.time.format.DateTimeFormatter;

@Service
public class PdfInvoiceService {

        public void generateInvoice(Booking booking, HttpServletResponse response)
                        throws IOException, DocumentException {
                Document document = new Document(PageSize.A4);
                PdfWriter.getInstance(document, response.getOutputStream());

                document.open();

                // Fonts
                Font fontTitle = FontFactory.getFont(FontFactory.HELVETICA_BOLD);
                fontTitle.setSize(22);
                fontTitle.setColor(new Color(13, 148, 136)); // Primary Teal

                Font fontHeader = FontFactory.getFont(FontFactory.HELVETICA_BOLD);
                fontHeader.setSize(14);
                fontHeader.setColor(Color.DARK_GRAY);

                Font fontNormal = FontFactory.getFont(FontFactory.HELVETICA);
                fontNormal.setSize(11);

                // Header Section
                Paragraph title = new Paragraph("PARKWARE SYSTEMS", fontTitle);
                title.setAlignment(Paragraph.ALIGN_CENTER);
                document.add(title);

                Paragraph subtitle = new Paragraph("Nexus Grand Mall, Velachery, Chennai", fontNormal);
                subtitle.setAlignment(Paragraph.ALIGN_CENTER);
                document.add(subtitle);
                document.add(new Paragraph("\n"));

                // Horizontal Line
                Paragraph line = new Paragraph(
                                "______________________________________________________________________________",
                                fontNormal);
                document.add(line);
                document.add(new Paragraph("\n"));

                // Invoice Body
                Paragraph invoiceHeading = new Paragraph("PARKING INVOICE", fontHeader);
                invoiceHeading.setAlignment(Paragraph.ALIGN_LEFT);
                document.add(invoiceHeading);
                document.add(new Paragraph("\n"));

                // Table for Details
                PdfPTable table = new PdfPTable(2);
                table.setWidthPercentage(100);
                table.setSpacingBefore(10f);

                addTableCell(table, "Booking Code:", fontHeader);
                addTableCell(table, booking.getBookingCode(), fontNormal);

                addTableCell(table, "Customer Name:", fontHeader);
                addTableCell(table, booking.getUser().getName(), fontNormal);

                addTableCell(table, "Vehicle Number:", fontHeader);
                addTableCell(table, booking.getVehicle().getPlateNumber() + " (" + booking.getVehicle().getType() + ")",
                                fontNormal);

                addTableCell(table, "Parking Slot:", fontHeader);
                addTableCell(table, booking.getSlot().getSlotNumber(), fontNormal);

                addTableCell(table, "Entry Time:", fontHeader);
                addTableCell(table,
                                booking.getActualEntry() != null
                                                ? booking.getActualEntry()
                                                                .format(DateTimeFormatter.ofPattern("dd-MM-yyyy HH:mm"))
                                                : booking.getStartTime().format(
                                                                DateTimeFormatter.ofPattern("dd-MM-yyyy HH:mm")),
                                fontNormal);

                addTableCell(table, "Exit Time:", fontHeader);
                addTableCell(table,
                                booking.getActualExit() != null
                                                ? booking.getActualExit()
                                                                .format(DateTimeFormatter.ofPattern("dd-MM-yyyy HH:mm"))
                                                : booking.getEndTime().format(
                                                                DateTimeFormatter.ofPattern("dd-MM-yyyy HH:mm")),
                                fontNormal);

                document.add(table);

                // Footer Section
                document.add(new Paragraph("\n\n"));
                Paragraph totalLabel = new Paragraph("TOTAL AMOUNT PAID:", fontHeader);
                document.add(totalLabel);

                Font fontTotal = FontFactory.getFont(FontFactory.HELVETICA_BOLD);
                fontTotal.setSize(20);
                fontTotal.setColor(new Color(13, 148, 136));
                Paragraph totalValue = new Paragraph("INR " + booking.getEstimatedAmount(), fontTotal);
                document.add(totalValue);

                document.add(new Paragraph("\n\n\n"));
                Paragraph footer = new Paragraph("Thank you for using Parkware Systems! Travel Safe.", fontNormal);
                footer.setAlignment(Paragraph.ALIGN_CENTER);
                document.add(footer);

                document.close();
        }

        private void addTableCell(PdfPTable table, String text, Font font) {
                PdfPCell cell = new PdfPCell(new Phrase(text, font));
                cell.setBorder(Rectangle.NO_BORDER);
                cell.setPadding(8);
                table.addCell(cell);
        }
}

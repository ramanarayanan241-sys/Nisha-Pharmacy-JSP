/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author hp
 */



import java.io.IOException;
import java.sql.*;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import com.itextpdf.text.*;
import com.itextpdf.text.pdf.*;

@WebServlet("/DownloadOrderServlet")
public class DownloadOrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int orderId;
        try {
            orderId = Integer.parseInt(request.getParameter("orderId"));
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid order ID!");
            return;
        }

        // Fetch order data
        String customerName;
        double totalAmount;
        Timestamp orderDate;
        String billDataJson;

        try (Connection conn = DriverManager.getConnection(
                "jdbc:sqlserver://localhost:1433;databaseName=nisha_pharmacy;user=rama;password=rama2003")) {

            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");

            CallableStatement cs = conn.prepareCall("{call sp_GetOrderById(?)}");
            cs.setInt(1, orderId);
            try (ResultSet rs = cs.executeQuery()) {
                if (!rs.next()) {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "Order not found!");
                    return;
                }
                
                customerName = rs.getString("customer_name");
                totalAmount = rs.getDouble("grand_total");
                orderDate = rs.getTimestamp("order_date");
                billDataJson = rs.getString("bill_data");
                
                rs.close();
            }
            

        } catch (Exception e) {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database error: " + e.getMessage());
            return;
        }

        // Set PDF response
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=order_" + orderId + ".pdf");

        try {
            Document document = new Document(PageSize.A4, 36, 36, 36, 36);
            PdfWriter.getInstance(document, response.getOutputStream());
            document.open();

            Font boldFont = new Font(Font.FontFamily.HELVETICA, 14, Font.BOLD);
            Font normalFont = new Font(Font.FontFamily.HELVETICA, 12, Font.NORMAL);

            // Header
            Paragraph pharmacyName = new Paragraph("NISHA PHARMACY", boldFont);
            pharmacyName.setAlignment(Element.ALIGN_CENTER);
            document.add(pharmacyName);

            Paragraph address = new Paragraph("Bazar Road, Srivilliputtur - 626125", normalFont);
            address.setAlignment(Element.ALIGN_CENTER);
            document.add(address);

            Paragraph phone = new Paragraph("Phone: 9894789433", normalFont);
            phone.setAlignment(Element.ALIGN_CENTER);
            document.add(phone);

            document.add(new Paragraph("============================================================"));

            // Order info
            document.add(new Paragraph("Order No: " + String.format("%06d", orderId), normalFont));
            document.add(new Paragraph("Customer Name: " + customerName, normalFont));
            document.add(new Paragraph("Date: " + new SimpleDateFormat("dd/MM/yyyy HH:mm").format(orderDate), normalFont));

            document.add(new Paragraph("============================================================"));

            // Table for items
            PdfPTable table = new PdfPTable(5); // S.No, Medicine Name, Rate, Quantity, Total
            table.setWidthPercentage(100);
            table.addCell("S.No");
            table.addCell("Medicine Name");
            table.addCell("Rate");
            table.addCell("Quantity");
            table.addCell("Total");

            if (billDataJson != null && !billDataJson.isEmpty()) {
                Gson gson = new Gson();
                java.lang.reflect.Type listType = new TypeToken<List<Map<String, Object>>>() {}.getType();
                List<Map<String, Object>> billItems = gson.fromJson(billDataJson, listType);

                for (Map<String, Object> item : billItems) {
                    table.addCell(String.valueOf(item.get("sno")));
                    table.addCell(String.valueOf(item.get("medicineName")));
                    table.addCell(String.valueOf(item.get("rate")));
                    table.addCell(String.valueOf(item.get("quantity")));
                    table.addCell(String.valueOf(item.get("total")));
                }
            }

            document.add(table);

            // Totals at the bottom
            double gstVal = totalAmount * 0.05;
            double netAmount = totalAmount + gstVal;

            document.add(new Paragraph("============================================================"));
            document.add(new Paragraph("Total Amount: " + String.format("%.2f", totalAmount), normalFont));
            document.add(new Paragraph("GST (5%): " + String.format("%.2f", gstVal), normalFont));
            document.add(new Paragraph("NET AMOUNT: " + String.format("%.2f", netAmount), boldFont));
            document.add(new Paragraph("============================================================"));

            // Footer
            document.add(new Paragraph("Thanks for choosing us!", normalFont));
            document.add(new Paragraph("Get well soon...!", normalFont));

            document.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
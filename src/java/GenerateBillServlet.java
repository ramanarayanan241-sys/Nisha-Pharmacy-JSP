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
import java.util.ArrayList;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.google.gson.Gson;
import com.google.gson.reflect.TypeToken;
import com.itextpdf.text.*;
import com.itextpdf.text.pdf.*;

@WebServlet("/GenerateBillServlet")
public class GenerateBillServlet extends HttpServlet {

    private static int billCounter = 1;

    private synchronized int getNextBillNumber() {
        return billCounter++;
    }

    private Connection getConnection() throws Exception {
        String url = "jdbc:sqlserver://localhost:1433;databaseName=nisha_pharmacy";
        String username = "rama";
        String password = "rama2003";
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        return DriverManager.getConnection(url, username, password);
    }

    // ===== PurchasedMedicine class =====
    public static class PurchasedMedicine {
        private int medicineId;
        private int quantity;
        private double rate;

        public PurchasedMedicine(int medicineId, int quantity, double rate) {
            this.medicineId = medicineId;
            this.quantity = quantity;
            this.rate = rate;
        }

        public int getMedicineId() { return medicineId; }
        public int getQuantity() { return quantity; }
        public double getRate() { return rate; }
    }

    // ===== Reduce stock for all medicines in a bill =====
    public static boolean reduceStockForBill(Connection conn, List<PurchasedMedicine> purchasedList) throws SQLException {
        String sql = "EXEC ReduceMedicineStock ?, ?";
        try {
            conn.setAutoCommit(false); // start transaction
            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                for (PurchasedMedicine item : purchasedList) {
                    
                    ps.setInt(1, item.getMedicineId());
                    ps.setInt(2, item.getQuantity());
                    
                    

                    int rows = ps.executeUpdate();
                    if (rows == 0) {
                        throw new SQLException("Not enough stock for medicineId: " + item.getMedicineId());
                    }
                }
            }
            return true;
        } catch (SQLException e) {
            conn.rollback();
            throw e;
        }
    }

    // ===== Parse JSON to PurchasedMedicine list =====
    private List<PurchasedMedicine> getPurchasedMedicinesFromJson(String json) {
        Gson gson = new Gson();
        java.lang.reflect.Type listType = new TypeToken<List<Map<String, String>>>() {}.getType();
        List<Map<String, String>> items = gson.fromJson(json, listType);
        List<PurchasedMedicine> purchasedList = new ArrayList<>();
        for (Map<String, String> item : items) {
            int id = Integer.parseInt(item.get("medicineId"));
            int qty = Integer.parseInt(item.get("quantity"));
            double rate = Double.parseDouble(item.get("rate"));
            purchasedList.add(new PurchasedMedicine(id, qty, rate));
        }
        return purchasedList;
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/pdf");

        String customerName = request.getParameter("customerName");
        String billDataJson = request.getParameter("billData");
        String billDate = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss").format(new Date());
        int billNo = getNextBillNumber();
        String savedPdfPath = "C:/Users/hp/Downloads/" + billNo + ".pdf";
        response.setHeader("Content-Disposition", "attachment; filename=\"" + billNo + ".pdf\"");

        double totalAmount = 0;
        double gstVal = 1.75;

        List<PurchasedMedicine> purchasedList = getPurchasedMedicinesFromJson(billDataJson);

        try (Connection conn = getConnection()) {

            conn.setAutoCommit(false); // start transaction

            // ===== Reduce stock =====
            reduceStockForBill(conn, purchasedList);

            // ===== Insert bill =====
            String sqlBill = "INSERT INTO bills (customer_name, bill_date, total_amount, pdf_file_path) VALUES (?, ?, ?, ?)";
            PreparedStatement psBill = conn.prepareStatement(sqlBill, Statement.RETURN_GENERATED_KEYS);
            psBill.setString(1, customerName);
            psBill.setString(2, billDate);
            double netAmount = purchasedList.stream().mapToDouble(p -> p.getQuantity() * p.getRate()).sum() + gstVal;
            psBill.setDouble(3, netAmount);
            psBill.setString(4, savedPdfPath);
            psBill.executeUpdate();

            ResultSet rs = psBill.getGeneratedKeys();
            int billId = 0;
            if (rs.next()) billId = rs.getInt(1);

            // ===== Insert bill items =====
            String sqlItem = "INSERT INTO bill_items (bill_id, medicineId, quantity, rate) VALUES (?, ?, ?, ?)";
            PreparedStatement psItem = conn.prepareStatement(sqlItem);
            for (PurchasedMedicine item : purchasedList) {
                psItem.setInt(1, billId);
                psItem.setInt(2, item.getMedicineId());
                psItem.setInt(3, item.getQuantity());
                psItem.setDouble(4, item.getRate());
                psItem.executeUpdate();
                totalAmount += item.getQuantity() * item.getRate();
            }

           

            // ===== Insert into daily_collection =====
String sqlCollection = "INSERT INTO daily_collection (bill_id, bill_time, net_amount) VALUES (?, ?, ?)";
            try (PreparedStatement psCollection = conn.prepareStatement(sqlCollection)) {
                psCollection.setInt(1, billId);
                psCollection.setTimestamp(2, new java.sql.Timestamp(System.currentTimeMillis())); // current time
                psCollection.setDouble(3, netAmount);
                psCollection.executeUpdate();
            }
conn.commit(); 

            // ===== Generate PDF =====
            Document document = new Document();
            PdfWriter.getInstance(document, response.getOutputStream());
            document.open();

            Font boldFont = new Font(Font.FontFamily.HELVETICA, 14, Font.BOLD);
            Font normalFont = new Font(Font.FontFamily.HELVETICA, 12, Font.NORMAL);

            Paragraph pharmacyName = new Paragraph("NISHA PHARMACY", boldFont);
            pharmacyName.setAlignment(Element.ALIGN_CENTER);
            document.add(pharmacyName);

            Paragraph address = new Paragraph("Bazar Road, Srivilliputtur - 626125", boldFont);
            address.setAlignment(Element.ALIGN_CENTER);
            document.add(address);

            Paragraph phone = new Paragraph("Phone: 9894789433", boldFont);
            phone.setAlignment(Element.ALIGN_CENTER);
            document.add(phone);

            document.add(new Paragraph("============================================================"));

            document.add(new Paragraph("Bill No: " + String.format("%06d", billNo), normalFont));
            document.add(new Paragraph("Customer Name: " + customerName, normalFont));
            document.add(new Paragraph("Date: " + new SimpleDateFormat("dd/MM/yyyy").format(new Date()), normalFont));

            document.add(new Paragraph("============================================================"));

            PdfPTable table = new PdfPTable(6);
            table.setWidthPercentage(100);
            table.addCell("Medicine ID");
            table.addCell("Medicine Name");
            table.addCell("Quantity");
            table.addCell("Rate");
            table.addCell("Mfg Date");
            table.addCell("Expiry Date");

            Gson gson = new Gson();
            java.lang.reflect.Type listType = new TypeToken<List<Map<String, String>>>() {}.getType();
            List<Map<String, String>> billItemsForPdf = gson.fromJson(billDataJson, listType);

            for (Map<String, String> item : billItemsForPdf) {
                table.addCell(item.get("medicineId"));
                table.addCell(item.get("medicineName"));
                table.addCell(item.get("quantity"));
                table.addCell(item.get("rate"));
                table.addCell(item.get("mfgDate"));
                table.addCell(item.get("expiryDate"));
            }

            document.add(table);

            document.add(new Paragraph("============================================================"));
            document.add(new Paragraph("Total Amount: " + String.format("%.2f", totalAmount), normalFont));
            document.add(new Paragraph("Less Disc: 0", normalFont));
            document.add(new Paragraph("GST: " + String.format("%.2f", gstVal), normalFont));
            document.add(new Paragraph("R.Off: 0", normalFont));
            document.add(new Paragraph("============================================================"));
            document.add(new Paragraph("NET AMOUNT: " + String.format("%.2f", totalAmount + gstVal), boldFont));
            document.add(new Paragraph("============================================================"));
            document.add(new Paragraph("Thanks for choosing us!", normalFont));
            document.add(new Paragraph("Get well soon...!", normalFont));

            document.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Failed to generate bill: " + e.getMessage());
        }
    }
}
/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author hp
 */
package com.example;

import java.io.*;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DownloadBillServlet")
public class DownloadBillServlet extends HttpServlet {

    private Connection getConnection() throws SQLException {
        // Change for your MSSQL connection
        String url = "jdbc:sqlserver://localhost:1433;databaseName=nisha_pharmacy";
        String user = "rama";
        String pass = "rama2003";
        return DriverManager.getConnection(url, user, pass);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String billIdStr = request.getParameter("billId");
        if (billIdStr == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Bill ID is required");
            return;
        }

        int billId = Integer.parseInt(billIdStr);
        String filePath = null;

        // ===== 1. Get file path from DB =====
        try (Connection conn = getConnection()) {
            String sql = "EXEC sp_GetBillPath ?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, billId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                filePath = rs.getString("pdf_file_path");
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Bill not found");
                return;
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }

        // ===== 2. Check file existence =====
        File file = new File(filePath);
        if (!file.exists()) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "File not found on server");
            return;
        }

        // ===== 3. Stream file to browser =====
        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=\"" + file.getName() + "\"");

        try (FileInputStream fis = new FileInputStream(file);
             OutputStream os = response.getOutputStream()) {
            byte[] buffer = new byte[4096];
            int bytesRead;
            while ((bytesRead = fis.read(buffer)) != -1) {
                os.write(buffer, 0, bytesRead);
            }
        }
    }
}
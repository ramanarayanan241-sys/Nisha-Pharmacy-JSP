/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author hp
 */
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateSupplierServlet")
public class UpdateSupplierServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int supplierId = Integer.parseInt(request.getParameter("supplierId"));
        String supplierName = request.getParameter("supplierName");
        String contactPerson = request.getParameter("contactPerson");
        String phoneNumber = request.getParameter("phoneNumber");
        String email = request.getParameter("email");
        String address = request.getParameter("address");
        String suppliedProducts = request.getParameter("suppliedProducts");

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            conn = DriverManager.getConnection(
                "jdbc:sqlserver://localhost:1433;databaseName=nisha_pharmacy;encrypt=false",
                "rama", "rama2003"
            );

            String sql = "{CALL sp_UpdateSupplier(?, ?, ?, ?, ?, ?, ?)}";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, supplierId);
            ps.setString(2, supplierName);
            ps.setString(3, contactPerson);
            ps.setString(4, phoneNumber);
            ps.setString(5, email);
            ps.setString(6, address);
            ps.setString(7, suppliedProducts);

            ps.executeUpdate();
            response.sendRedirect("addsupplier.jsp?status=updated");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("addsupplier.jsp?status=error");
        } finally {
            try { if (ps != null) ps.close(); if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
}
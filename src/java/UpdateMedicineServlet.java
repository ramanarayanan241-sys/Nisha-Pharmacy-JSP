/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author hp
 */
import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;

@WebServlet("/UpdateMedicineServlet")
public class UpdateMedicineServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("medicineId");
        String medicineName = request.getParameter("medicineName");
        String rate = request.getParameter("rate");
        String quantity = request.getParameter("quantity");
        String stock = request.getParameter("stock");
        String manufactureDate = request.getParameter("manufactureDate");
        String expiryDate = request.getParameter("expiryDate");

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            conn = DriverManager.getConnection(
                "jdbc:sqlserver://localhost:1433;databaseName=nisha_pharmacy;encrypt=false",
                "rama", "rama2003"
            );

            String sql = "{CALL sp_UpdateMedicine(?, ?, ?, ?, ?, ?, ?)}";
            CallableStatement cs = conn.prepareCall(sql);
            cs.setInt(1, Integer.parseInt(id));
            cs.setString(2, medicineName);
            cs.setBigDecimal(3, new java.math.BigDecimal(rate));
            cs.setInt(4, Integer.parseInt(quantity));
            cs.setInt(5, Integer.parseInt(stock));
            cs.setDate(6, java.sql.Date.valueOf(manufactureDate));
            cs.setDate(7, java.sql.Date.valueOf(expiryDate));
            
            cs.executeUpdate();

         
            response.sendRedirect("viewmedicines.jsp?updated=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("editmedicine.jsp?id=" + id + "&error=1");
        } finally {
            try { if (ps != null) ps.close(); } catch(Exception ex) {}
            try { if (conn != null) conn.close(); } catch(Exception ex) {}
        }
    }
}
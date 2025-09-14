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

@WebServlet("/AddMedicineServlet")
public class AddMedicineServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String MedicineName= request.getParameter("medicineName");
        String Rate = request.getParameter("rate");
        String Quantity = request.getParameter("quantity");
        String Stock = request.getParameter("stock");
        String ManufactureDate = request.getParameter("manufactureDate");
        String ExpiryDate=request.getParameter("expiryDate");
        Connection conn = null;
        PreparedStatement ps = null;

        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            conn = DriverManager.getConnection(
                "jdbc:sqlserver://localhost:1433;databaseName=nisha_pharmacy;encrypt=false",
                "rama", "rama2003"
            );

           String sql = "{CALL sp_AddMedicine(?, ?, ?, ?, ?, ?)}";
             ps = conn.prepareStatement(sql);
             ps.setString(1, MedicineName);
             ps.setBigDecimal(2, new java.math.BigDecimal(Rate));
             ps.setInt(3, Integer.parseInt(Quantity));
             ps.setInt(4, Integer.parseInt(Stock));
             ps.setDate(5, java.sql.Date.valueOf(ManufactureDate));
             ps.setDate(6, java.sql.Date.valueOf(ExpiryDate));
             ps.executeUpdate();
            response.sendRedirect("addmedicine.jsp?msg=success");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("addmedicine.jsp?msg=error");
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception ex) {}
            try { if (conn != null) conn.close(); } catch (Exception ex) {}
        }
    }
    
}
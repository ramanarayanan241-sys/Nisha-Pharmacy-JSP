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

@WebServlet("/DeleteBillServlet")
public class DeleteBillServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("bill_id");  
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            conn = DriverManager.getConnection(
                "jdbc:sqlserver://localhost:1433;databaseName=nisha_pharmacy;encrypt=false",
                "rama", "rama2003"
            );

            // 1️⃣ Check if this bill has items
            String checkSql = "SELECT COUNT(*) FROM bill_items WHERE bill_id = ?";
            ps = conn.prepareStatement(checkSql);
            ps.setInt(1, Integer.parseInt(id));
            rs = ps.executeQuery();

            int count = 0;
            if (rs.next()) {
                count = rs.getInt(1);
            }
            rs.close();
            ps.close();

            if (count > 0) {
                // 2️⃣ Delete from bill_items first
                String sqlItems = "DELETE FROM bill_items WHERE bill_id = ?";
                ps = conn.prepareStatement(sqlItems);
                ps.setInt(1, Integer.parseInt(id));
                ps.executeUpdate();
                ps.close();
            }

            // 3️⃣ Delete the bill itself
            String sqlBill = "DELETE FROM bills WHERE bill_id = ?";
            ps = conn.prepareStatement(sqlBill);
            ps.setInt(1, Integer.parseInt(id));
            ps.executeUpdate();
            ps.close();

            response.sendRedirect("bill.jsp?deleted=1");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("bill.jsp?error=1");
        } finally {
            try { if (rs != null) rs.close(); } catch(Exception ex) {}
            try { if (ps != null) ps.close(); } catch(Exception ex) {}
            try { if (conn != null) conn.close(); } catch(Exception ex) {}
        }
    }
}
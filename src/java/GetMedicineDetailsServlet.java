/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author hp
 */
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.json.JSONObject;
@WebServlet("/GetMedicineDetailsServlet")
public class GetMedicineDetailsServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        PrintWriter out = response.getWriter();

        String medIdParam = request.getParameter("medicineId");

        if (medIdParam == null || medIdParam.trim().isEmpty()) {
            out.print("{\"error\":\"medicineId is required\"}");
            return;
        }

        int medicineId;
        try {
            medicineId = Integer.parseInt(medIdParam);
        } catch (NumberFormatException e) {
            out.print("{\"error\":\"Invalid medicineId format\"}");
            return;
        }

        Connection con = null;
        CallableStatement cs = null;
        ResultSet rs = null;

        try {
            // 1. Load driver
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");

            // 2. Connect to SQL Server
            String url = "jdbc:sqlserver://localhost:1433;databaseName=nisha_pharmacy";
            String username = "rama";  // change to your username
            String password = "rama2003"; // change to your password
            con = DriverManager.getConnection(url, username, password);

            // 3. Call stored procedure
            cs = con.prepareCall("{call sp_GetMedicineDetails(?)}");
            cs.setInt(1, medicineId);

            rs = cs.executeQuery();

            if (rs.next()) {
                JSONObject obj = new JSONObject();
                obj.put("medicineName", rs.getString("medicineName"));
                obj.put("rate", rs.getDouble("rate"));
                obj.put("mfgDate", rs.getString("manufactureDate"));
                obj.put("expiryDate", rs.getString("expiryDate"));

                out.print(obj.toString());
            } else {
                out.print("{}");
            }

        } catch (Exception e) {
            e.printStackTrace();
            out.print("{\"error\":\"" + e.getMessage() + "\"}");
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (cs != null) cs.close(); } catch (Exception e) {}
            try { if (con != null) con.close(); } catch (Exception e) {}
        }
    }
}
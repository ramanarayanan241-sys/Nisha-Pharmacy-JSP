/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author hp
 * 
 * 
 * 
 * 
 */





import java.io.IOException;
import java.sql.*;
import java.util.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.google.gson.Gson;

@WebServlet("/PlaceOrderServlet")
public class PlaceOrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        String customerName = request.getParameter("customer_name");
        String customerMobile = request.getParameter("customer_mobile");
        String customerAddress = request.getParameter("customer_address");
        double grandTotal = Double.parseDouble(request.getParameter("grand_total"));

        List<Map<String,Object>> cart = (List<Map<String,Object>>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            response.getWriter().println("Cart is empty!");
            return;
        }

        // Convert cart to JSON
        Gson gson = new Gson();
        String billDataJson = gson.toJson(cart);

        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            Connection con = DriverManager.getConnection(
                "jdbc:sqlserver://localhost:1433;databaseName=nisha_pharmacy;user=rama;password=rama2003"
            );

            String sql = "INSERT INTO orders (customer_name, customer_mobile, customer_address, grand_total, bill_data) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, customerName);
            ps.setString(2, customerMobile);
            ps.setString(3, customerAddress);
            ps.setDouble(4, grandTotal);
            ps.setString(5, billDataJson);

            ps.executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            int orderId = 0;
            if (rs.next()) {
                orderId = rs.getInt(1);
            }

            rs.close();
            ps.close();
            con.close();

            session.removeAttribute("cart"); // Clear cart
            response.sendRedirect("orders.jsp?orderId=" + orderId);

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Database error: " + e.getMessage());
        }
    }
}
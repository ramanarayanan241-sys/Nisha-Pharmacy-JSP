/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author hp
 */
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/OrdersServlet")
public class OrdersServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<Map<String, Object>> orders = new ArrayList<>();

        try (Connection con = DriverManager.getConnection(
                "jdbc:sqlserver://localhost:1433;databaseName=nisha_pharmacy;user=rama;password=rama2003");
             PreparedStatement ps = con.prepareStatement("call sp_GetAllOrders()");
             ResultSet rs = ps.executeQuery()) {
            
            while (rs.next()) {
                Map<String, Object> order = new HashMap<>();
                order.put("orderId", rs.getInt("order_id"));
                order.put("customerName", rs.getString("customer_name"));
                order.put("customerMobile", rs.getString("customer_mobile"));
                order.put("customerAddress", rs.getString("customer_address"));
                order.put("grandTotal", rs.getBigDecimal("grand_total"));
                order.put("orderDate", rs.getTimestamp("order_date"));
                orders.add(order);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("ordersList", orders);
        request.getRequestDispatcher("orders.jsp").forward(request, response);
    }
}
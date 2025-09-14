/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author hp
 */

import java.io.IOException;
import java.util.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {
    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String medicineName = request.getParameter("medicineName");
        double rate = Double.parseDouble(request.getParameter("rate"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        String manufactureDate = request.getParameter("manufactureDate");
        String expiryDate = request.getParameter("expiryDate");

        HttpSession session = request.getSession();
        List<Map<String, Object>> cart =
                (List<Map<String, Object>>) session.getAttribute("cart");

        if (cart == null) {
            cart = new ArrayList<>();
        }

        boolean exists = false;
        for (Map<String, Object> item : cart) {
            if (item.get("medicineName").equals(medicineName)) {
                int oldQty = (int) item.get("quantity");
                item.put("quantity", oldQty + quantity);
                exists = true;
                break;
            }
        }

        if (!exists) {
            Map<String, Object> item = new HashMap<>();
            item.put("medicineName", medicineName);
            item.put("rate", rate);
            item.put("quantity", quantity);
            item.put("manufactureDate", manufactureDate);
            item.put("expiryDate", expiryDate);
            cart.add(item);
        }

        session.setAttribute("cart", cart);
        response.sendRedirect("cart.jsp");
    }
}
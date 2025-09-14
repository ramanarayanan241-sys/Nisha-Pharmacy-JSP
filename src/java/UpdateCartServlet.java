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

@WebServlet("/UpdateCartServlet")
public class UpdateCartServlet extends HttpServlet {
    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String medicineName = request.getParameter("medicineName");
        String action = request.getParameter("action");

        HttpSession session = request.getSession();
        List<Map<String, Object>> cart =
                (List<Map<String, Object>>) session.getAttribute("cart");

        if (cart != null) {
            Iterator<Map<String, Object>> iterator = cart.iterator();
            while (iterator.hasNext()) {
                Map<String, Object> item = iterator.next();
                if (item.get("medicineName").equals(medicineName)) {
                    int qty = (int) item.get("quantity");
                    if ("increase".equals(action)) {
                        item.put("quantity", qty + 1);
                    } else if ("decrease".equals(action)) {
                        if (qty > 1) {
                            item.put("quantity", qty - 1);
                        } else {
                            iterator.remove(); // remove item if qty becomes 0
                        }
                    }
                    break;
                }
            }
            session.setAttribute("cart", cart);
        }

        response.sendRedirect("cart.jsp");
    }
}
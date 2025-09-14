<%-- 
    Document   : cart
    Created on : 17-Aug-2025, 11:55:08?am
    Author     : hp
--%>

<%@ page import="java.util.*, java.text.DecimalFormat" %>
<!DOCTYPE html>
<html>
<head>
    <title>Shopping Cart</title>
    <meta charset="UTF-8">
    <link href="vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">

    <!-- Additional CSS Files -->
    <link rel="stylesheet" href="assets/css/fontawesome.css">
    <link rel="stylesheet" href="assets/css/templatemo-lugx-gaming.css">
    <link rel="stylesheet" href="assets/css/owl.css">
    <link rel="stylesheet" href="assets/css/animate.css">
    <link rel="stylesheet"href="https://unpkg.com/swiper@7/swiper-bundle.min.css"/>

    <style>
        table { width: 90%; border-collapse: collapse; margin: 20px auto; }
        th, td { padding: 10px; border: 1px solid #ccc; text-align: center; }
        th { background: #f2f2f2; }
        .form-container { width:90%; margin:20px auto; border:1px solid #ccc; padding:15px; border-radius:6px; background:#fafafa; }
        input, textarea { width:100%; padding:6px; margin-bottom:10px; }
        h2,h3 { text-align:center; }
        button { padding:8px 15px; margin:5px; border:none; border-radius:4px; cursor:pointer; }
        .continue { background:#2196F3; color:white; }
        .place { background:#4CAF50; color:white; }
        .empty { background:#f44336; color:white; }
        .back { background:#9E9E9E; color:white; }
    </style>
    <script>
        function placeOrder() {
            document.getElementById("orderForm").submit();
        }
    </script>
</head>
<body>

<h2>Shopping Cart</h2>

<table>
    <tr>
        <th>S.No</th>
        <th>Medicine Name</th>
        <th>Rate</th>
        <th>Quantity</th>
        <th>Total</th>
    </tr>
<%
    List<Map<String,Object>> cart = (List<Map<String,Object>>) session.getAttribute("cart");
    double grandTotal = 0;
    int sno = 1;

    if (cart != null && !cart.isEmpty()) {
        for (Map<String,Object> item : cart) {
            String medName = (String) item.get("medicineName");
            double rate = Double.parseDouble(item.get("rate").toString());
            int qty = Integer.parseInt(item.get("quantity").toString());
            double total = rate * qty;
            grandTotal += total;

            // Update cart map with S.No and total
            item.put("sno", sno++);
            item.put("total", total);
%>
    <tr>
        <td><%= item.get("sno") %></td>
        <td><%= medName %></td>
        <td><%= rate %></td>
        <td><%= qty %></td>
        <td><%= total %></td>
    </tr>
<%
        }
    } else {
%>
    <tr>
        <td colspan="5">Your cart is empty.</td>
    </tr>
<%
    }
%>
</table>

<div style="width:90%; margin:auto; text-align:right; font-weight:bold; font-size:18px;">
    Grand Total:  <%= new DecimalFormat("0.00").format(grandTotal) %>
</div>

<div class="form-container">
<h3>Customer Details</h3>
<form id="orderForm" action="PlaceOrderServlet" method="post">
    <label>Customer Name:</label>
    <input type="text" name="customer_name" required>

    <label>Mobile No:</label>
    <input type="text" name="customer_mobile" required pattern="[0-9]{10}" maxlength="10">

    <label>Address:</label>
    <textarea name="customer_address" rows="3" required></textarea>

    <input type="hidden" name="grand_total" value="<%= grandTotal %>">

    <div style="text-align:center;">
        <button type="button" class="continue" onclick="window.location.href='product.jsp'">Continue Shopping</button>
        <button type="button" class="place" onclick="placeOrder()">Place Order</button>
        <button type="submit" class="empty" formaction="EmptyCartServlet" formmethod="post">Empty Cart</button>
        <button type="button" class="back" onclick="history.back()">Back</button>
    </div>
</form>
</div>
    <footer>
    <div class="container">
      <div class="col-lg-12">
        <p>Copyright © 2048 LUGX Gaming Company. All rights reserved. &nbsp;&nbsp; <a rel="nofollow" href="https://templatemo.com" target="_blank">Design: TemplateMo</a></p>
      </div>
    </div>
  </footer>

</body>
</html>
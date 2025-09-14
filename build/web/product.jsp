<%-- 
    Document   : product
    Created on : 17-Aug-2025, 12:02:39?pm
    Author     : hp
--%>

<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>Available Medicines</title>
    <link href="vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">

    <!-- Additional CSS Files -->
    <link rel="stylesheet" href="assets/css/fontawesome.css">
    <link rel="stylesheet" href="assets/css/templatemo-lugx-gaming.css">
    <link rel="stylesheet" href="assets/css/owl.css">
    <link rel="stylesheet" href="assets/css/animate.css">
    <link rel="stylesheet"href="https://unpkg.com/swiper@7/swiper-bundle.min.css"/>

    <style>
        table {
            width: 90%;
            border-collapse: collapse;
            margin: 20px auto;
        }
        th, td {
            padding: 10px;
            border: 1px solid #ccc;
            text-align: center;
        }
        th {
            background: #f2f2f2;
        }
        button {
            padding: 6px 12px;
            background: #4CAF50;
            color: white;
            border: none;
            cursor: pointer;
        }
        button:hover {
            background: #45a049;
        }
        input[type="number"] {
            width: 60px;
            text-align: center;
        }
    </style>
</head>
<body>

<h2 style="text-align:center;">Available Medicines</h2>

<table>
    <tr>
        <th>Medicine ID</th>
        <th>Medicine Name</th>
        <th>Rate</th>
        <th>Quantity</th>
        <th>Manufacture Date</th>
        <th>Expiry Date</th>
        <th>Action</th>
    </tr>

    <%
        // Database connection directly in JSP
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String url = "jdbc:sqlserver://localhost:1433;databaseName=nisha_pharmacy"; // change YourDB
        String user = "rama";       // change username
        String pass = "rama2003"; // change password

        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            con = DriverManager.getConnection(url, user, pass);

            ps = con.prepareStatement(
                "SELECT medicineId, medicineName, rate,quantity,manufactureDate, expiryDate FROM addmedicines"
            );
            rs = ps.executeQuery();

            while (rs.next()) {
                int medId = rs.getInt("medicineId");
                String medName = rs.getString("medicineName");
                double rate = rs.getDouble("rate");
                int quantity = rs.getInt("quantity");
                String mfd = rs.getString("manufactureDate");
                String exp = rs.getString("expiryDate");
    %>
    <tr>
    <td><%= medId %></td>
    <td><%= medName %></td>
    <td><%= rate %></td>
    <td><%= quantity %></td>
    <td><%= mfd %></td>
    <td><%= exp %></td>
    <td>
        <form action="CartServlet" method="post">
            <input type="hidden" name="medicineId" value="<%= medId %>">
            <input type="hidden" name="medicineName" value="<%= medName %>">
            <input type="hidden" name="rate" value="<%= rate %>">
            <input type="hidden" name="quantity" value="<%= quantity %>">
            <input type="hidden" name="manufactureDate" value="<%= mfd %>">
            <input type="hidden" name="expiryDate" value="<%= exp %>">

            <button type="submit" class="btn btn-warning">Add to Cart</button>
        </form>
    </td>
</tr>
    <% 
            }
        } catch (Exception e) {
            out.println("<tr><td colspan='8'>Error: " + e.getMessage() + "</td></tr>");
            e.printStackTrace();
        } finally {
            if (rs != null) try { rs.close(); } catch (Exception e) {}
            if (ps != null) try { ps.close(); } catch (Exception e) {}
            if (con != null) try { con.close(); } catch (Exception e) {}
        }
    %>
</table>

<div style="text-align:center; margin-top:20px;">
    <a href="cart.jsp">
        <button type="button">View Cart</button>
    </a>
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
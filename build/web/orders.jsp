<%-- 
    Document   : orders
    Created on : 17-Aug-2025, 1:03:30?pm
    Author     : hp
--%>


<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Bill Records</title>
    <link href="vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">


    <!-- Additional CSS Files -->
    <link rel="stylesheet" href="assets/css/fontawesome.css">
    <link rel="stylesheet" href="assets/css/templatemo-lugx-gaming.css">
    <link rel="stylesheet" href="assets/css/owl.css">
    <link rel="stylesheet" href="assets/css/animate.css">
    <link rel="stylesheet"href="https://unpkg.com/swiper@7/swiper-bundle.min.css"/>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>


    <style>
        table { border-collapse: collapse; width: 100%; }
        th, td { padding: 8px 12px; border: 1px solid #ccc; text-align: left; }
        th { background-color: #f4f4f4; }
        
        
        h2 {
            text-align: center;
            margin-bottom: 25px;
        }
      
    </style>
</head>
<body>
<h2>Bill Records</h2>
<div class="container mt-5">

<%
    String dbURL = "jdbc:sqlserver://localhost:1433;databaseName=nisha_pharmacy";
    String dbUser = "rama";
    String dbPass = "rama2003";

    try {
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPass);
        String sql = "sp_GetOrders";
        PreparedStatement ps = conn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
%>

<table>
   <tr>
            <th>S.no</th>
            <th>Name</th>
            <th>Mobile</th>
            <th>Address</th>
            <th>Grand Total</th>
            <th>Date</th>
            <th>Action</th>
        </tr>
<%
        while (rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("order_id") %></td>
        <td><%= rs.getString("customer_name") %></td>
        <td><%= rs.getString("customer_mobile") %></td>
        <td><%= rs.getString("customer_address") %></td>
        <td><%= rs.getBigDecimal("grand_total") %></td>
        <td><%= rs.getTimestamp("order_date") %></td>
        <td>
            <a href="<%=request.getContextPath()%>/DownloadOrderServlet?orderId=<%= rs.getInt("order_id") %>" class="btn btn-primary">Download</a>
            <a href="DeleteOrderServlet?orderId=<%= rs.getInt("order_id") %>" class="btn btn-danger">Delete</a>   
           
        </td>
        
    </tr>
<%
        }
        rs.close();
        ps.close();
        conn.close();
    } catch (Exception e) {
        out.println("<p style='color:red'>Error: " + e.getMessage() + "</p>");
    }
%>
</table><br>
<div class="form-group"> 
                <a href="index.jsp" class="btn btn-secondary">Back</a>
           </div>
</div>
<footer>
    <div class="container">
      <div class="col-lg-12">
        <p>Copyright Â© 2048 LUGX Gaming Company. All rights reserved. &nbsp;&nbsp; <a rel="nofollow" href="https://templatemo.com" target="_blank">Design: TemplateMo</a></p>
      </div>
    </div>
  </footer>    

</body>
</html>
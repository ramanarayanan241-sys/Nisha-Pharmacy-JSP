<%-- 
    Document   : bill
    Created on : 15-Aug-2025, 1:57:40 pm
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
        String sql = "EXEC sp_GetAllBills";
        PreparedStatement ps = conn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
%>

<table>
    <tr>
        <th>Bill ID</th>
        <th>Customer Name</th>
        <th>Bill Date</th>
        <th>Total Amount</th>
        <th>Download</th>
    </tr>
<%
        while (rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("bill_id") %></td>
        <td><%= rs.getString("customer_name") %></td>
        <td><%= rs.getTimestamp("bill_date") %></td>
        <td><%= rs.getBigDecimal("total_amount") %></td>
        <td>
            <a href="DownloadBillServlet?billId=<%= rs.getInt("bill_id") %>" class="btn btn-primary">
                Download
            </a>
           <a href="DeleteBillServlet?bill_id=<%= rs.getInt("bill_id") %>" 
   onclick="return confirm('Are you sure you want to delete this bill?');" 
   class="btn btn-danger">
   Delete
</a>   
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

<a href="billingprocess.jsp" class="btn btn-secondary ml-2">Back</a><br>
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
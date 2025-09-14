<%-- 
    Document   : editsupplier
    Created on : 14-Aug-2025, 12:16:14 pm
    Author     : hp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<%
    String supplierIdStr = request.getParameter("supplierId");
    int supplierId = 0;
    String supplierName = "", contactPerson = "", phoneNumber = "", email = "", address = "", suppliedProducts = "";

    if (supplierIdStr != null && !supplierIdStr.isEmpty()) {
        supplierId = Integer.parseInt(supplierIdStr);

        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            conn = DriverManager.getConnection(
                "jdbc:sqlserver://localhost:1433;databaseName=nisha_pharmacy;encrypt=false",
                "rama", "rama2003"
            );

            String sql = "sp_GetSupplierById(?)";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, supplierId);
            rs = ps.executeQuery();

            if (rs.next()) {
                supplierName = rs.getString("supplierName");
                contactPerson = rs.getString("contactPerson");
                phoneNumber = rs.getString("phoneNumber");
                email = rs.getString("email");
                address = rs.getString("address");
                suppliedProducts = rs.getString("suppliedProducts");
            }

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); if (ps != null) ps.close(); if (conn != null) conn.close(); } catch (Exception e) {}
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Supplier</title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@100;200;300;400;500;600;700;800;900&display=swap" rel="stylesheet">


    <!-- Bootstrap core CSS -->
    <link href="vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">


    <!-- Additional CSS Files -->
    <link rel="stylesheet" href="assets/css/fontawesome.css">
    <link rel="stylesheet" href="assets/css/templatemo-lugx-gaming.css">
    <link rel="stylesheet" href="assets/css/owl.css">
    <link rel="stylesheet" href="assets/css/animate.css">
    <link rel="stylesheet"href="https://unpkg.com/swiper@7/swiper-bundle.min.css"/>
    
    <style>
        h2 {
            text-align: center;
            margin-bottom: 25px;
        }
        </style>
</head>
<body>
<div class="container mt-4">
    <h2>Edit Supplier</h2>
    <form action="UpdateSupplierServlet" method="post">
        <input type="hidden" name="supplierId" value="<%= supplierId %>">

        <div class="mb-3">
            <label>Supplier Name</label>
            <input type="text" name="supplierName" class="form-control" value="<%= supplierName %>" required>
        </div>

        <div class="mb-3">
            <label>Contact Person</label>
            <input type="text" name="contactPerson" class="form-control" value="<%= contactPerson %>">
        </div>

        <div class="mb-3">
            <label>Phone Number</label>
            <input type="text" name="phoneNumber" class="form-control" value="<%= phoneNumber %>">
        </div>

        <div class="mb-3">
            <label>Email</label>
            <input type="email" name="email" class="form-control" value="<%= email %>">
        </div>

        <div class="mb-3">
            <label>Address</label>
            <textarea name="address" class="form-control"><%= address %></textarea>
        </div>

        <div class="mb-3">
            <label>Supplied Products</label>
            <input type="text" name="suppliedProducts" class="form-control" value="<%= suppliedProducts %>">
        </div>

        <button type="submit" class="btn btn-success">Update Supplier</button>
        <a href="addsupplier.jsp" class="btn btn-secondary">Cancel</a>
    </form>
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
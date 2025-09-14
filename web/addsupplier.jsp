<%-- 
    Document   : addsupplier
    Created on : 14-Aug-2025, 12:10:28 pm
    Author     : hp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Supplier</title>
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
</head>
<body>
<div class="container mt-4">
    <h2>Add Supplier</h2>
    <form action="AddSupplierServlet" method="post">
        <div class="mb-3">
            <label>Supplier Name</label>
            <input type="text" name="supplierName" class="form-control" required>
        </div>
        <div class="mb-3">
            <label>Contact Person</label>
            <input type="text" name="contactPerson" class="form-control">
        </div>
        <div class="mb-3">
            <label>Phone Number</label>
            <input type="text" name="phoneNumber" class="form-control">
        </div>
        <div class="mb-3">
            <label>Email</label>
            <input type="email" name="email" class="form-control">
        </div>
        <div class="mb-3">
            <label>Address</label>
            <textarea name="address" class="form-control"></textarea>
        </div>
        <div class="mb-3">
            <label>Supplied Products</label>
            <input type="text" name="suppliedProducts" class="form-control" placeholder="Comma separated (e.g. Dolophor, Paracetamol)">
        </div>
        <button type="submit" class="btn btn-primary">Add Supplier</button>
         <a href="index.jsp" class="btn btn-secondary">Back</a>
    </form>

    <hr>
    <h2>All Suppliers</h2>
    <table class="table table-bordered table-striped">
        <thead>
        <tr>
            <th>Supplier Name</th>
            <th>Contact Person</th>
            <th>Phone</th>
            <th>Email</th>
            <th>Address</th>
            <th>Supplied Products</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <%
            try {
                Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
                Connection conn = DriverManager.getConnection(
                        "jdbc:sqlserver://localhost:1433;databaseName=nisha_pharmacy;encrypt=false",
                        "rama", "rama2003");

                String sql = "{CALL sp_GetAllSuppliers()}";
           PreparedStatement ps = conn.prepareStatement(sql);
              ResultSet rs = ps.executeQuery();

                while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getString("supplierName") %></td>
            <td><%= rs.getString("contactPerson") %></td>
            <td><%= rs.getString("phoneNumber") %></td>
            <td><%= rs.getString("email") %></td>
            <td><%= rs.getString("address") %></td>
            <td><%= rs.getString("suppliedProducts") %></td>
            <td>
                <a href="editsupplier.jsp?supplierId=<%= rs.getInt("supplierId") %>" class="btn btn-warning btn-sm">Edit</a>
                <a href="DeleteSupplierServlet?supplierId=<%= rs.getInt("supplierId") %>" class="btn btn-danger btn-sm"
                   onclick="return confirm('Are you sure you want to delete this supplier?');">Delete</a>
            </td>
        </tr>
        <%
                }
                rs.close();
                ps.close();
                conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        %>
        </tbody>
    </table>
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
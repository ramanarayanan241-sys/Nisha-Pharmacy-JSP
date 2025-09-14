<%-- 
    Document   : viewmedicines
    Created on : 14-Aug-2025, 10:47:02 am
    Author     : hp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>

<html>
<head>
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

    <title>View Medicines</title>
    
     <style>
        h2 {
            text-align: center;
            margin-bottom: 25px;
        }
        </style>
 
</head>
<body>
<div class="container mt-4">
    <h2>Medicines List</h2>
    <table class="table table-bordered table-striped">
        <thead>
            <tr>
                <th>ID</th>
                <th>Medicine Name</th>
                <th>Rate</th>
                <th>Quantity</th>
                <th>Stock</th>
                <th>Manufacture Date</th>
                <th>Expiry Date</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
        <%
            Connection conn = null;
            PreparedStatement ps = null;
            ResultSet rs = null;
            try {
                Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
                conn = DriverManager.getConnection(
                    "jdbc:sqlserver://localhost:1433;databaseName=nisha_pharmacy;encrypt=false",
                    "rama", "rama2003"
                );

               String sql = "{CALL sp_storemedicine}";
               CallableStatement cs = conn.prepareCall(sql);
                  rs = cs.executeQuery();
                while(rs.next()) {
        %>
            <tr>
                <td><%= rs.getInt("medicineId") %></td>
                <td><%= rs.getString("medicineName") %></td>
                <td><%= rs.getBigDecimal("rate") %></td>
                <td><%= rs.getInt("quantity") %></td>
                <td><%= rs.getInt("stock") %></td>
                <td><%= rs.getDate("manufactureDate") %></td>
                <td><%= rs.getDate("expiryDate") %></td>
                <td>
                    <a href="editmedicine.jsp?id=<%= rs.getInt("medicineId") %>" class="btn btn-warning btn-sm">Edit</a>
                    <a href="DeleteMedicineServlet?id=<%= rs.getInt("medicineId") %>" 
                       class="btn btn-danger btn-sm" 
                       onclick="return confirm('Are you sure you want to delete this medicine?');">
                       Delete
                    </a>
                </td>
            </tr>
        <%
                }
            } catch(Exception e) {
                e.printStackTrace();
            } finally {
                try { if (rs != null) rs.close(); } catch(Exception ex) {}
                try { if (ps != null) ps.close(); } catch(Exception ex) {}
                try { if (conn != null) conn.close(); } catch(Exception ex) {}
            }
        %>
        </tbody>
    </table>
        <a href="medicineinventory.jsp" class="btn btn-secondary">Back</a>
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


 
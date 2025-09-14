<%-- 
    Document   : editmedicine
    Created on : 14-Aug-2025, 10:57:57 am
    Author     : hp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>


<html>
<head>
    <title>Edit Medicine</title>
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
    <h2>Edit Medicine</h2>
    <%
        String id = request.getParameter("id");
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String medicineName = "", rate = "", quantity = "", stock = "", manufactureDate = "", expiryDate = "";

        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            conn = DriverManager.getConnection(
                "jdbc:sqlserver://localhost:1433;databaseName=nisha_pharmacy;encrypt=false",
                "rama", "rama2003"
            );

            CallableStatement cs = conn.prepareCall("{call sp_GetMedicineById(?)}");
            cs.setInt(1,  Integer.parseInt(id));
            rs = cs.executeQuery();

            if (rs.next()) {
                medicineName = rs.getString("medicineName");
                rate = rs.getBigDecimal("rate").toString();
                quantity = String.valueOf(rs.getInt("quantity"));
                stock = String.valueOf(rs.getInt("stock"));
                manufactureDate = rs.getDate("manufactureDate").toString();
                expiryDate = rs.getDate("expiryDate").toString();
            } else {
                out.println("<p class='text-danger'>Medicine not found!</p>");
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch(Exception ex) {}
            try { if (ps != null) ps.close(); } catch(Exception ex) {}
            try { if (conn != null) conn.close(); } catch(Exception ex) {}
        }
    %>

    <form action="UpdateMedicineServlet" method="post">
        <input type="hidden" name="medicineId" value="<%= id %>">

        <div class="mb-3">
            <label class="form-label">Medicine Name</label>
            <input type="text" name="medicineName" value="<%= medicineName %>" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Rate</label>
            <input type="number" step="0.01" name="rate" value="<%= rate %>" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Quantity</label>
            <input type="number" name="quantity" value="<%= quantity %>" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Stock</label>
            <input type="number" name="stock" value="<%= stock %>" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Manufacture Date</label>
            <input type="date" name="manufactureDate" value="<%= manufactureDate %>" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Expiry Date</label>
            <input type="date" name="expiryDate" value="<%= expiryDate %>" class="form-control" required>
        </div>

        <button type="submit" class="btn btn-primary">Update</button>
        <a href="viewmedicines.jsp" class="btn btn-secondary">Cancel</a>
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

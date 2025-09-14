<%-- 
    Document   : expiryalerts
    Created on : 14-Aug-2025, 11:54:03 am
    Author     : hp
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@ page import="java.sql.*" %>


<html>
<head>
    <title>Expiry Date Alerts</title>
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
    <h2>Expiry Date Alerts</h2>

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

            String sql = "{CALL sp_GetExpiredMedicines()}";
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();

            boolean hasAlerts = false;

            while (rs.next()) {
                hasAlerts = true;
    %>
                <div class="alert alert-warning">
                    ⚠ <strong>Expired Medicine:</strong> <%= rs.getString("medicineName") %>  
                    (Expiry Date: <%= rs.getDate("expiryDate") %>)
                </div>
    <%
            }

            if (!hasAlerts) {
    %>
                <div class="alert alert-success">
                    ✅ No expired medicines found.
                </div>
    <%
            }
        } catch (Exception e) {
            out.println("<p style='color:red;'>Error loading expiry alerts.</p>");
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ex) {}
            try { if (ps != null) ps.close(); } catch (Exception ex) {}
            try { if (conn != null) conn.close(); } catch (Exception ex) {}
        }
    %>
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
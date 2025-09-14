<%-- 
    Document   : salesReport
    Created on : 16-Aug-2025, 12:08:56 pm
    Author     : hp
--%>

<%@page import="java.math.BigDecimal"%>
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

    <title>Sales Report</title>
    
     <style>
        h2 {
            text-align: center;
            margin-bottom: 25px;
        }
        </style>
 
</head>
<body>
<div class="container mt-4">
    <h2>Sales List</h2>
    <table class="table table-bordered table-striped">
        <thead>
            <tr>
                <th>SNO</th>
                <th>Bill ID</th>
                <th>Bill Time</th>
                <th>Net Amount</th>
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

               String sql = "EXEC sp_GetDailyCollection";
               CallableStatement cs = conn.prepareCall(sql);
                  rs = cs.executeQuery();
                while(rs.next()) {
        %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getInt("bill_id") %></td>
                <td><%= rs.getString("bill_time") %></td>
                <td><%= rs.getBigDecimal("net_amount") %></td>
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
        
        </table>

<%  // <-- place it here, after the table
    BigDecimal totalAmount = BigDecimal.ZERO;
    try {
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        conn = DriverManager.getConnection(
            "jdbc:sqlserver://localhost:1433;databaseName=nisha_pharmacy;encrypt=false",
            "rama", "rama2003"
        );

        String totalSql = "EXEC sp_GetDailyTotal";
        ps = conn.prepareStatement(totalSql);
        rs = ps.executeQuery();
        if (rs.next()) {
            totalAmount = rs.getBigDecimal("total");
        }
    } catch(Exception e) {
        e.printStackTrace();
    } finally {
        try { if (rs != null) rs.close(); } catch(Exception ex) {}
        try { if (ps != null) ps.close(); } catch(Exception ex) {}
        try { if (conn != null) conn.close(); } catch(Exception ex) {}
    }
%>

<div> 
    <input type="number" value="<%= totalAmount %>" readonly><br>
</div><br><br>
      
<form action="clearDailyCollection.jsp" method="post">
    <button type="submit" class="btn btn-success">Ready For Tomorrow Calculation</button>
</form><br><br>

<a href="billingprocess.jsp" class="btn btn-secondary ml-2">Back</a>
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


 
<%-- 
    Document   : reportandanalysis
    Created on : 17-Aug-2025, 8:47:29?am
    Author     : hp
--%>

<%@page import="java.math.BigDecimal"%>
<%@page import="java.util.HashMap"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.Iterator"%>

<%@ page import="java.sql.*, java.util.*, java.math.BigDecimal" %>
<%
    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    Map<String, BigDecimal> dailySales = new LinkedHashMap<>();

    try {
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        conn = DriverManager.getConnection(
            "jdbc:sqlserver://localhost:1433;databaseName=nisha_pharmacy;encrypt=false",
            "rama", "rama2003"
        );

        String sql = "sp_GetDailyCollectionSummary";
        ps = conn.prepareStatement(sql);
        rs = ps.executeQuery();

        while (rs.next()) {
            dailySales.put(rs.getString("day"), rs.getBigDecimal("total"));
        }
    } catch(Exception e) {
        e.printStackTrace();
    } finally {
        try { if (rs != null) rs.close(); } catch(Exception ex) {}
        try { if (ps != null) ps.close(); } catch(Exception ex) {}
        try { if (conn != null) conn.close(); } catch(Exception ex) {}
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Sales Report - Bar Chart</title>
    <link href="vendor/bootstrap/css/bootstrap.min.css" rel="stylesheet">


    <!-- Additional CSS Files -->
    <link rel="stylesheet" href="assets/css/fontawesome.css">
    <link rel="stylesheet" href="assets/css/templatemo-lugx-gaming.css">
    <link rel="stylesheet" href="assets/css/owl.css">
    <link rel="stylesheet" href="assets/css/animate.css">
    <link rel="stylesheet"href="https://unpkg.com/swiper@7/swiper-bundle.min.css"/>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<style>
        h2 {
            text-align: center;
            margin-bottom: 25px;
        }
        </style>

    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body>
    <h2>Daily Sales Report</h2>
<div class="container mt-5">
    <!-- Debug print -->
    <h4>Debug Data:</h4>
    <% for (Map.Entry<String, BigDecimal> e : dailySales.entrySet()) { %>
        <p><%= e.getKey() %> = <%= e.getValue() %></p>
    <% } %>

    <!-- Chart -->
    <canvas id="salesChart" width="600" height="400"></canvas>

    <script>
        // Labels (dates)
        const labels = [
            <% for (String day : dailySales.keySet()) { %>
                "<%= day %>",
            <% } %>
        ];

        // Data (totals as numbers)
        const data = [
            <% for (BigDecimal total : dailySales.values()) { %>
                <%= total != null ? total.doubleValue() : 0 %>,
            <% } %>
        ];

        const ctx = document.getElementById('salesChart').getContext('2d');
        new Chart(ctx, {
            type: 'bar',
            data: {
                labels: labels,
                datasets: [{
                    label: 'Total Sales',
                    data: data,
                    backgroundColor: 'rgba(54, 162, 235, 0.6)',
                    borderColor: 'rgba(54, 162, 235, 1)',
                    borderWidth: 1
                }]
            },
            options: {
                responsive: false,
                scales: {
                    y: {
                        beginAtZero: true,
                        ticks: {
                            // force integers
                            callback: function(value) {
                                return value;
                            }
                        }
                    }
                }
            }
        });
    </script>
        <a href="billingprocess.jsp" class="btn btn-secondary ml-2">Back</a>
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
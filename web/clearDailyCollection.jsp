<%-- 
    Document   : clearDailyCollection
    Created on : 17-Aug-2025, 8:32:09?am
    Author     : hp
--%>

<%@ page import="java.sql.*" %>
<%
    try {
        Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
        Connection conn = DriverManager.getConnection(
            "jdbc:sqlserver://localhost:1433;databaseName=nisha_pharmacy;encrypt=false",
            "rama", "rama2003"
        );

        String deleteSql = "DELETE FROM daily_collection";
        PreparedStatement ps = conn.prepareStatement(deleteSql);
        ps.executeUpdate();

        ps.close();
        conn.close();

        // redirect back
        response.sendRedirect("salesReport.jsp");
    } catch(Exception e) {
        e.printStackTrace();
    }
%>

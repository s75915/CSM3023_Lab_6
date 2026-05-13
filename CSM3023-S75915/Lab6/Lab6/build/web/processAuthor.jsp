<%-- 
    Document   : processAuthor
    Created on : 13 May 2026, 1:24:49 pm
    Author     : S75915 MOHD AZAMUDDIN BIN MAT YAMAN
--%>

<%@ page import="java.sql.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Processing...</title>
</head>
<body>
     <link rel="stylesheet" type="text/css" href="style.css">   
    <%
        String authno = request.getParameter("authno");
        String name = request.getParameter("name");
        String address = request.getParameter("address");
        String city = request.getParameter("city");
        String state = request.getParameter("state");
        String zip = request.getParameter("zip");

        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            // Update the URL, username, and password according to your local setup
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/CSA3023", "root", "admin");

            String sql = "INSERT INTO Author (authno, name, address, city, state, zip) VALUES (?, ?, ?, ?, ?, ?)";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, authno);
            pstmt.setString(2, name);
            pstmt.setString(3, address);
            pstmt.setString(4, city);
            pstmt.setString(5, state);
            pstmt.setString(6, zip);

            int row = pstmt.executeUpdate();
            if (row > 0) {
                out.println("<h3>Record successfully inserted!</h3>");
                out.println("<p>Author ID " + authno + " has been registered.</p>");
            }
        } catch (Exception e) {
            out.println("<h3>Error: " + e.getMessage() + "</h3>");
        } finally {
            if (pstmt != null) pstmt.close();
            if (conn != null) conn.close();
        }
    %>
    <br>
    <a href="insertAuthor.jsp">Back to Registration</a>
</body>
</html>

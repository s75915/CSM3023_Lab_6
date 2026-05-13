<%-- 
    Document   : processStudent
    Created on : 13 May 2026, 3:02:11?pm
    Author     : S75915 MOHD AZAMUDDIN BIN MAT YAMAN
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<jsp:useBean id="studentBean" class="lab6.com.Book" scope="request" />
<jsp:setProperty name="studentBean" property="*" />

<html>
     <title>PROCESS STUDENT</title>
     <head></head>
     <h2>Processing....</h2>
        <body>
               <link rel="stylesheet" href="style.css">
<%
    // Check if Regex validation passed in the Bean
    if (studentBean.getStuid().equals("INVALID")) {
        response.sendRedirect("errorStudent.jsp");
    } else {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/CSA3023", "root", "admin");
            
            String sql = "INSERT INTO Student (stuid, stuname, stuprogram) VALUES (?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, studentBean.getStuid());
            ps.setString(2, studentBean.getStuname());
            ps.setString(3, studentBean.getStuprogram());
            
            int result = ps.executeUpdate();
            if (result > 0) {
                out.println("<h3>Record Inserted Successfully!</h3>");
                out.println("<a href='displayStudent.jsp'>View Records</a>");
            }
            con.close();
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    }
%>

</body>
</html>
<%-- 
    Document   : SampleInsertionRecord
    Created on : 13 May 2026, 12:31:57 pm
    Author     : S75915 MOHD AZAMUDDIN BIN MAT YAMAN
--%>

<%@ page import="java.sql.*" %>
<html>
<body>
    <link rel="stylesheet" href="style.css">
    <h2>Lab 6 - Task 1 - Sample Insertion records into MySQL through JSP's page</h2>
<%
    try {
        // 1. Ensure the driver is loaded
        Class.forName("com.mysql.jdbc.Driver");
                
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/CSA3023", "root", "admin");
        
        Statement stmt = con.createStatement();
        String query = "INSERT INTO FirstTable VALUES ('Welcome to access MySQL database with JSP...!')";
        
        int i = stmt.executeUpdate(query);
        
        if(i > 0) {
            out.print("Record inserted successfully!");
        }
        
        con.close();
    } catch(Exception e) {
        // This will print the error message so you can see EXACTLY why it failed
        out.print("<b>Error detected:</b> " + e.toString());
    }
%>
</body>
</html>



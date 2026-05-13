<%-- 
    Document   : displayStudent
    Created on : 13 May 2026, 6:43:22?pm
    Author     : S75915 MOHD AZAMUDDIN BIN MAT YAMAN
--%>

<%@ page import="java.sql.*" %>
<html>
<body>
    <link rel="stylesheet" href="style.css">
    <h2>Student Records</h2>
    <table border="1">
        <tr><th>ID</th><th>Name</th><th>Program</th></tr>
        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/CSA3023", "root", "admin");
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("SELECT * FROM Student");
                while(rs.next()) {
        %>
        <tr>
            <td><%= rs.getString("stuid") %></td>
            <td><%= rs.getString("stuname") %></td>
            <td><%= rs.getString("stuprogram") %></td>
        </tr>
        <%
                }
                con.close();
            } catch (Exception e) { out.println(e); }
        %>
    </table>
</body>
</html>

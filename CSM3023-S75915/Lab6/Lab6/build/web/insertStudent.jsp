<%-- 
    Document   : insertStudent
    Created on : 13 May 2026, 2:59:48 pm
    Author     : S75915 MOHD AZAMUDDIN BIN MAT YAMAN
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
<head><title>Student Registration</title></head>
<body>
       <link rel="stylesheet" href="style.css">
    <h2>Register New Student</h2>
    <form action="processStudent.jsp" method="post">
        Author No (ID): <input type="text" name="stuid" required> <br>
        Name: <input type="text" name="stuname" required> <br>
        Programme: 
        <select name="stuprogram">
            <option value="IM">BSc with IM</option>
            <option value="Software Engineering">BSc Soft. Eng.</option>
            <option value="Robotics">BSc in Robotics</option>
        </select> <br><br>
        <input type="submit" value="Submit">
        <input type="reset" value="Cancel">
    </form>
</body>
</html>
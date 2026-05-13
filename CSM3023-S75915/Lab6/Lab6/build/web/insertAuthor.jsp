<%-- 
    Document   : insertAuthor
    Created on : 13 May 2026, 1:23:22 pm
    Author     : s75915 MOHD AZAMUDDIN BIN MAT YAMAN
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register New Author</title>
</head>
<body>
    <link rel="stylesheet" type="text/css" href="style.css">
    <h2>Author Registration</h2>
    <form action="processAuthor.jsp" method="post">
        <table>
            <tr>
                <td>Author No:</td>
                <td><input type="text" name="authno" required></td>
            </tr>
            <tr>
                <td>Name:</td>
                <td><input type="text" name="name" required></td>
            </tr>
            <tr>
                <td>Address:</td>
                <td><input type="text" name="address"></td>
            </tr>
            <tr>
                <td>City:</td>
                <td><input type="text" name="city"></td>
            </tr>
            <tr>
                <td>State:</td>
                <td><input type="text" name="state"></td>
            </tr>
            <tr>
                <td>Zip:</td>
                <td>
                    <select name="zip">
                        <option value="">Select Zip</option>
                        <option value="50000">50000</option>
                        <option value="60000">60000</option>
                        <option value="70000">70000</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td><input type="submit" value="Submit"></td>
                <td><input type="reset" value="Cancel"></td>
            </tr>
        </table>
    </form>
</body>
</html>

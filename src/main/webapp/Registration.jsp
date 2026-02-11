<%@ page language="java" contentType="text/html; charset=UTF-8" 
    pageEncoding="UTF-8"%>
    
<%-- JSTL Core taglib - use this exact URI for modern Jakarta EE / Tomcat 10+ --%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Registration</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f9;
            margin: 0;
            padding: 20px;
        }
        .container {
            max-width: 500px;
            margin: 40px auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            color: #333;
        }
        label {
            display: block;
            margin: 15px 0 5px;
            font-weight: bold;
            color: #555;
        }
        input[type="text"],
        input[type="number"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
            font-size: 16px;
        }
        input[type="submit"] {
            width: 100%;
            padding: 12px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 5px;
            font-size: 18px;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background-color: #45a049;
        }
        .message {
            padding: 10px;
            margin: 10px 0;
            border-radius: 5px;
        }
        .success { background-color: #dff0d8; color: #3c763d; }
        .error   { background-color: #f2dede; color: #a94442; }
    </style>
</head>
<body>

<div class="container">
    <h2>Student Registration</h2>

    <%-- Optional: Show success/error message if redirected back with parameters --%>
    <c:if test="${not empty param.message}">
        <div class="message ${param.status == 'success' ? 'success' : 'error'}">
            <c:out value="${param.message}"/>
        </div>
    </c:if>

    <form action="registerStudent" method="post">
        <label for="firstName">First Name:</label>
        <input type="text" id="firstName" name="firstName" required 
               placeholder="Enter first name" maxlength="50">

        <label for="lastName">Last Name:</label>
        <input type="text" id="lastName" name="lastName" required 
               placeholder="Enter last name" maxlength="50">

        <label for="age">Age:</label>
        <input type="number" id="age" name="age" required 
               min="10" max="100" placeholder="Enter age">

        <input type="submit" value="Register Student">
    </form>
</div>

</body>
</html>
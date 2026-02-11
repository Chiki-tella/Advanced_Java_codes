<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head><title>JSTL Test</title></head>
<body>
    <c:set var="name" value="M from Kigali" />
    <h1>Hello <c:out value="${name}" /></h1>
    <c:forEach var="i" begin="1" end="5">
        <p>Number: ${i}</p>
    </c:forEach>
</body>
</html>
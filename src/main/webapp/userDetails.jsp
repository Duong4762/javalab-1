<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User information</title>
</head>
<body>
    <p><a href="<%= request.getContextPath() %>/logout">Logout</a></p>

    <p><strong>Firstname:</strong> ${user.firstName}</p>
    <p><strong>Lastname:</strong> ${user.lastName}</p>
    <p><strong>Username:</strong> ${user.username}</p>
    <p><strong>Address:</strong> ${user.address}</p>
    <p><strong>Phone number:</strong> ${user.phone}</p>
</body>
</html>

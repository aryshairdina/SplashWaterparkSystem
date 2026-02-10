<%-- 
    Document   : logout
    Created on : Jan 18, 2025, 2:33:04 PM
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
       <% 
    session.invalidate(); 
    response.sendRedirect("index.html"); 
%>

    </body>
</html>

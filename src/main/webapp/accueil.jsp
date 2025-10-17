<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Accuiel</title>
</head>
<body>
<%
String user =(String) session.getAttribute("username");
if(user == null){
	response.sendRedirect("index.jsp");
}
%>
<h2>Bienvenue<%= user %>!</h2>
<a href="LogoutServlet">Se deconnecter</a>
</body>
</html>
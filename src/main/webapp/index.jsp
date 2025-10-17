<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>Hello JSP Java server page: Une page JSP est transformée en servlet Java par le serveur (Tomcat) avant d’être exécutée.</h1>
<forum action="LoginServlet" method="post" style="color:brown">
Nom d'utilisateur:<input type="text" name="user" ><br>
Mot de passe: <input type="password" name="pass" ><br>
<input type="submit" value="Se connecter" style="color:brown" >
</forum>
<% 
    String erreur = (String) request.getAttribute("erreur");
    if(erreur != null) out.println("<p style='color:red'>" + erreur + "</p>");
%>
</body>
</html>
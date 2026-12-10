<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="escape.jspf" %>
<%
String userName = (String) session.getAttribute("authenticatedUser");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>BCML Grocery Main Page</title>
    <link rel="stylesheet" href="css/site.css">
</head>
<body>
<%@ include file="header.jspf" %>
<h1 align="center">Welcome to Big Cooperate Money Laundering</h1>

<h2 align="center"><a href="listprod.jsp">Begin Shopping</a></h2>
<h2 align="center"><a href="listorder.jsp">List All Orders</a></h2>

<% if (userName == null) { %>
<h2 align="center"><a href="login.jsp">Log In</a></h2>
<% } else { %>
<h3 align="center">Signed in as: <%= escapeHtml(userName) %></h3>
<h2 align="center"><a href="logout.jsp">Log Out</a></h2>
<% } %>

<h2 align="center"><a href="account.jsp">Account Information</a></h2>
<h2 align="center"><a href="orders.jsp">Order Information</a></h2>
<h2 align="center"><a href="admin.jsp">Administrator Report</a></h2>
<h2 align="center"><a href="warehouse.jsp">Warehouse Management</a></h2>

<h3 align="center">Shipment Tests</h3>
<p align="center"><a href="ship.jsp?orderId=1">Process order 1</a> |
    <a href="ship.jsp?orderId=3">Process order 3</a></p>
<p align="center"><small>Shipment processing changes inventory once implemented. Use the lab sample database for these tests.</small></p>
</body>
</html>

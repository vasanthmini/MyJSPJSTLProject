<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.text.SimpleDateFormat, java.text.ParseException, java.util.Date" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert Employee Record</title>
</head>
<body>

<%
String firstName = request.getParameter("firstName");
String lastName = request.getParameter("lastName");
int age = Integer.parseInt(request.getParameter("age"));
String phone_number = request.getParameter("phone_number");
String jDate = request.getParameter("join_date");

java.util.Date join_date = null;
SimpleDateFormat sd = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
SimpleDateFormat sqlFormat = new SimpleDateFormat("yyyy-MM-dd");
try {
    join_date = sd.parse(jDate);
} catch (ParseException pe) {
    pe.printStackTrace();
}
String joinDateStr = sqlFormat.format(join_date);
%>

<sql:setDataSource var="myDB" driver="com.mysql.cj.jdbc.Driver"
    url="jdbc:mysql://localhost:3306/myjava"
    user="root" password="mini1307"/>

<sql:update dataSource="${myDB}" var="count">
    INSERT INTO employees(firstName, lastName, phone_number, age, join_date)
    VALUES (?, ?, ?, ?, ?);
    <sql:param value="<%=firstName%>" />
    <sql:param value="<%=lastName%>" />
    <sql:param value="<%=phone_number%>" />
    <sql:param value="<%=age%>" />
    <sql:param value="<%=joinDateStr%>" />
</sql:update>

<div id="output">
    <h1>Record Inserted Successfully!</h1>
    <button onclick="history.back()">Go Back</button>
</div>

</body>
</html>

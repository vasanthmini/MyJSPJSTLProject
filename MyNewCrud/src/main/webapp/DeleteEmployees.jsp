<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Delete Employee</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 40px;
            background-color: #f9f9f9;
        }
        form {
            border: 2px solid #444;
            padding: 20px;
            width: 350px;
            background-color: #e8f4ff;
            border-radius: 8px;
            margin: 0 auto;
        }
        input[type="submit"] {
            background-color: #d9534f;
            color: white;
            padding: 10px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background-color: #c9302c;
        }
        h1 {
            text-align: center;
        }
    </style>
</head>
<body>

<sql:setDataSource var="myDB" 
    driver="com.mysql.cj.jdbc.Driver" 
    url="jdbc:mysql://localhost:3306/myjava" 
    user="root" 
    password="mini1307" />

<sql:query var="ids" dataSource="${myDB}">
    SELECT id, firstName, lastName FROM employees;
</sql:query>

<form action="DeleteEmployees.jsp" method="post">
    <h1>Delete Employee Record</h1>

    <label for="id">Select Employee ID:</label><br>
    <select name="id" id="id" required>
        <option value="">--Select ID--</option>
        <c:forEach var="row" items="${ids.rows}">
            <option value="${row.id}">${row.id} - ${row.firstName} ${row.lastName}</option>
        </c:forEach>
    </select><br><br>

    <input type="submit" value="Delete">
</form>

<!-- Delete action -->
<c:if test="${param.id != null}">
    <sql:update dataSource="${myDB}">
        DELETE FROM employees WHERE id = ?
        <sql:param value="${param.id}" />
    </sql:update>

    <h2 style="color:green;text-align:center;">✅ Employee with ID ${param.id} deleted successfully!</h2>
</c:if>

</body>
</html>

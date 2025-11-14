<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.text.SimpleDateFormat, java.text.ParseException, java.util.Date" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Employee Management</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      margin: 30px;
      line-height: 1.6;
      background: #2A7B9B;
background: linear-gradient(327deg, rgba(42, 123, 155, 1) 0%, rgba(87, 199, 133, 1) 50%, rgba(237, 221, 83, 1) 100%);
    }
     .forme {
  width: 500px;
  margin: 40px auto;
  padding: 20px;
  border: 2px solid black;
  border-radius: 8px;
  background: lightblue;
  font-family: Arial, sans-serif;
}

.field-row {
  display: flex;
  align-items: center;
  gap: 10px; /* space between items */
  margin: 10px 0;
  font-family: Arial, sans-serif;
}

.field-row label {
  margin-right: 5px;
}

.field-row input[type="text"] {
  padding: 5px;
  width:200px;
  border: 1px solid #ccc;
  border-radius: 4px;
}

    form {
      border: 2px solid red;
      padding: 20px;
      margin-bottom: 30px;
      border-radius: 8px;
      width: 350px;
      margin:0px auto 30px auto;
        }

    input[type="text"],
    input[type="number"],
    input[type="datetime-local"] {
      width: 100%;
      margin: 5px 0 10px 0;
      border:none;
      border-bottom:1px solid green;
      padding: 8px;
      box-sizing: border-box;
      outline:none;
    }

    input[type="submit"] {
      background-color: #007BFF;
      color: white;
      border: none;
      padding: 10px 15px;
      cursor: pointer;
      border-radius: 5px;
    }

    input[type="submit"]:hover {
      background-color: red;
    }

    h1 {
      color: #333;
    }
  </style>
</head>
<body>

  <!-- Insert Form -->
  <form action="InserEmployees.jsp" method="POST">
    <h1>Insert Employee</h1>
    <input type="text" name="firstName" placeholder="First Name" required><br>
    <input type="text" name="lastName" placeholder="Last Name" required><br>
    <input type="number" name="age" placeholder="Age" required><br>
    <input type="text" name="phone_number" placeholder="Phone Number" required><br>
    <input type="datetime-local" name="join_date" required><br>
    <input type="submit" value="Submit">
  </form>

  <!-- Update Form -->
  <sql:setDataSource var="myDB" driver="com.mysql.cj.jdbc.Driver" url="jdbc:mysql://localhost:3306/myjava" user="root" password="mini1307"/>
<sql:query dataSource="${myDB}" var="ids">
select id from employees
</sql:query>
  

    <form action="updateEmployee.jsp" method="POST" class="forme">
    
    
<label>Id:</label>
<select name="myId" style="margin-top:0px;">

<c:forEach var="myId" items="${ids.rows}">
<option value="${myId.id}">${myId.id}</option>
</c:forEach>
</select>  
    
<h1>UPdate Record Form
</h1>
<div class="field-row">
<label>Field</label><input type="checkbox" name="myField" value="firstName">firstName<label>value</label> <input type="text" name="firstNameInput"> <br>
</div><div class="field-row">
<label>Field</label><input type="checkbox" name="myField" value="lastName">lastNam<label>value</label> <input type="text" name="lastNameInput"> <br>
</div><div class="field-row">
<label>Field</label><input type="checkbox" name="myField" value="phone_number">phone_number<label>value</label> <input type="text" name="phone_numberInput"> <br>
</div><div class="field-row">
<label>Field</label><input type="checkbox" name="myField" value="age">age<label>value</label> <input type="text" name="ageInput"> <br>
</div><div class="field-row">
<label>Field</label><input type="checkbox"name="myField" value="join_date">join_date<label>value</label> <input type="datetime-local" name="join_dateInput"> <br>
</div>
    <input type="submit" value="Submit">
</form>


<form action="ListEmployees.jsp" method="post">
<h2> List record employees
</h2>
    <input type="submit" value="Submit">
</form>

<form action="DeleteEmployees.jsp" method="post">
<h2> Delete record employees
</h2>
    <input type="submit" value="Submit">
</form>






</body>

</html>

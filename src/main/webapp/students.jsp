<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Students</title>
  <style>
    body{font-family:system-ui,Segoe UI,Arial;padding:2rem;}
    table{border-collapse:collapse;width:100%;max-width:700px}
    th,td{border:1px solid #ddd;padding:.5rem;text-align:left}
    th{background:#f7f7f7}
    a{margin-right:.5rem}
  </style>
</head>
<body>
  <h1>Students</h1>
  <p>
    <a href="index.jsp">Home</a>
    <a href="add.jsp">Add Student</a>
    <a href="https://www.google.com">Google</a>
  </p>
  <table>
    <thead>
      <tr><th>ID</th><th>Full Name</th><th>Email</th></tr>
    </thead>
    <tbody>
      <c:forEach var="s" items="${students}">
        
        <tr>
          <td>${s.id}</td>
          <td>${s.fullName}</td>
          <td>${s.email}</td>
          <td>********</td>
        </tr>
      </c:forEach>
      <c:if test="${empty students}">
        <tr><td colspan="3">No data.</td></tr>
      </c:if>
    </tbody>
  </table>
</body>
</html>

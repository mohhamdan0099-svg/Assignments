
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ninjas</title>
</head>
<body>

    <h1>New Ninja</h1>

    <form:form action="/add/ninja" method="post" modelAttribute="ninja">

        <form:label path="firstName">First Name:</form:label>
        <form:input path="firstName"/>
        <form:errors path="firstName"/>

        <br>

        <form:label path="lastName">Last Name:</form:label>
        <form:input path="lastName"/>
        <form:errors path="lastName"/>

        <br>

        <form:label path="age">Age:</form:label>
        <form:input path="age"/>
        <form:errors path="age"/>

        <br>

        <label for="dojoId">Select Dojo:</label>

	<select name="dojoId" id="dojoId" required>

    <option value="">-- Select a Dojo --</option>

    <c:forEach var="dojo" items="${dojos}">
        <option value="${dojo.id}">
            <c:out value="${dojo.name}"/>
        </option>
    </c:forEach>

</select>

        <br>

        <input type="submit" value="Create">

    </form:form>

    <a href="/dojo">Back to Dojos</a>

</body>
</html>

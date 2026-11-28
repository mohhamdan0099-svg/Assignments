
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dojos</title>
</head>
<body>

    <h1>New Dojo</h1>

    <form:form action="/add/dojo" method="post" modelAttribute="dojo">

        <form:label path="name">Name:</form:label>
        <form:errors path="name"/>
        <form:input path="name"/>

        <input type="submit" value="Create">

    </form:form>

    <hr>

    <h2>All Dojos</h2>

    <c:forEach var="dojo" items="${dojos}">
        <p>
            <a href="/dojo/${dojo.id}">
                <c:out value="${dojo.name}"/>
            </a>
        </p>
    </c:forEach>

    <a href="/ninja">Add a Ninja</a>

</body>
</html>

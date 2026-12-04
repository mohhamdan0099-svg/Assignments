
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>New Product</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-slate-100 min-h-screen text-slate-800 p-8">

    <div class="max-w-xl mx-auto bg-white rounded-xl shadow-md p-8">

        <h1 class="text-3xl font-bold text-blue-700 mb-4">New Product</h1>

        <a href="/" class="text-blue-600 hover:text-blue-800 hover:underline mb-6 inline-block">
            Go home
        </a>

        <form:form action="/products/create" method="post" modelAttribute="product"
                   cssClass="flex flex-col gap-3">

            <form:label path="name" cssClass="font-medium">Name:</form:label>
            <form:errors path="name" cssClass="text-red-500 text-sm"/>
            <form:input path="name" type="text"
                        cssClass="border border-slate-300 rounded-lg p-2 focus:outline-none focus:ring-2 focus:ring-blue-400"/>

            <form:label path="description" cssClass="font-medium">Description:</form:label>
            <form:errors path="description" cssClass="text-red-500 text-sm"/>
            <form:input path="description" type="text"
                        cssClass="border border-slate-300 rounded-lg p-2 focus:outline-none focus:ring-2 focus:ring-blue-400"/>

            <form:label path="price" cssClass="font-medium">Price:</form:label>
            <form:errors path="price" cssClass="text-red-500 text-sm"/>
            <form:input path="price" type="number" min="0.01" step="0.01"
                        cssClass="border border-slate-300 rounded-lg p-2 focus:outline-none focus:ring-2 focus:ring-blue-400"/>

            <input type="submit" value="Submit"
                   class="bg-blue-600 hover:bg-blue-700 text-white font-medium py-2 px-5 rounded-lg cursor-pointer mt-3 transition"/>

        </form:form>

    </div>

</body>
</html>

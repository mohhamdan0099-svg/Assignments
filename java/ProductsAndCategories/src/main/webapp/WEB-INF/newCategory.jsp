
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>New Category</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-slate-100 min-h-screen text-slate-800 p-8">

    <div class="max-w-xl mx-auto bg-white rounded-xl shadow-md p-8">

        <h1 class="text-3xl font-bold text-blue-700 mb-4">
            Create a New Category
        </h1>

        <a href="/" class="text-blue-600 hover:text-blue-800 hover:underline mb-6 inline-block">
            Go Home
        </a>

        <form:form action="/categories/create" method="post" modelAttribute="category"
                   cssClass="flex flex-col gap-3">

            <form:label path="name" cssClass="font-medium">
                Category Name:
            </form:label>

            <form:input path="name" type="text"
                        cssClass="border border-slate-300 rounded-lg p-2 focus:outline-none focus:ring-2 focus:ring-blue-400"/>

            <input type="submit" value="Create Category"
                   class="bg-blue-600 hover:bg-blue-700 text-white font-medium py-2 px-5 rounded-lg cursor-pointer mt-3 transition"/>

        </form:form>

    </div>

</body>
</html>


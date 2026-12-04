
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home Page</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-slate-100 min-h-screen text-slate-800 p-8">

    <div class="max-w-5xl mx-auto bg-white rounded-xl shadow-md p-8">

        <h1 class="text-3xl font-bold text-blue-700 mb-6">
            Home Page
        </h1>

        <div class="flex gap-4 mb-8">
            <a href="/products/new"
               class="bg-blue-600 hover:bg-blue-700 text-white px-5 py-2 rounded-lg transition">
                New Product
            </a>

            <a href="/categories/new"
               class="bg-indigo-600 hover:bg-indigo-700 text-white px-5 py-2 rounded-lg transition">
                New Category
            </a>
        </div>

        <table class="w-full border-collapse">

            <thead>
                <tr class="bg-blue-100 text-blue-900">
                    <th class="text-left p-4 border border-blue-200">Products</th>
                    <th class="text-left p-4 border border-blue-200">Categories</th>
                </tr>
            </thead>

            <tbody>
                <tr>

                    <td class="p-4 border border-slate-200 align-top">
                        <c:forEach var="product" items="${products}">
                            <p class="mb-3">
                                <a href="/products/${product.id}"
                                   class="text-blue-600 hover:text-blue-800 hover:underline font-medium">
                                    <c:out value="${product.name}"/>
                                </a>
                            </p>
                        </c:forEach>
                    </td>

                    <td class="p-4 border border-slate-200 align-top">
                        <c:forEach var="category" items="${categories}">
                            <p class="mb-3">
                                <a href="/categories/${category.id}"
                                   class="text-indigo-600 hover:text-indigo-800 hover:underline font-medium">
                                    <c:out value="${category.name}"/>
                                </a>
                            </p>
                        </c:forEach>
                    </td>

                </tr>
            </tbody>

        </table>

    </div>

</body>
</html>


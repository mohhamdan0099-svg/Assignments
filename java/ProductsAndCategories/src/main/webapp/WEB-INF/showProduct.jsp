
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Product Details</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-slate-100 min-h-screen text-slate-800 p-8">

    <div class="max-w-2xl mx-auto bg-white rounded-xl shadow-md p-8">

        <h1 class="text-3xl font-bold text-blue-700 mb-6">
            <c:out value="${product.name}"/>
        </h1>

        <p class="mb-4">
            <strong class="text-slate-700">Description:</strong>
            <c:out value="${product.description}"/>
        </p>

        <p class="mb-6">
            <strong class="text-slate-700">Price:</strong>
            $<c:out value="${product.price}"/>
        </p>

        <h2 class="text-xl font-semibold text-slate-700 mb-4">
            Categories
        </h2>

        <div class="mb-6">
            <c:forEach var="category" items="${product.categories}">
                <p class="mb-3">
                    <a href="/categories/${category.id}"
                       class="text-blue-600 hover:text-blue-800 hover:underline font-medium">
                        <c:out value="${category.name}"/>
                    </a>
                </p>
            </c:forEach>
        </div>

        <hr class="border-slate-200 my-6">

        <h2 class="text-xl font-semibold text-slate-700 mb-4">
            Add a Category
        </h2>

        <form action="/products/${product.id}/addCategory" method="post"
              class="flex flex-col gap-4">

            <select name="categoryId"
                    class="border border-slate-300 rounded-lg p-2 focus:outline-none focus:ring-2 focus:ring-blue-400">

                <c:forEach var="category" items="${categories}">
                    <option value="${category.id}">
                        <c:out value="${category.name}"/>
                    </option>
                </c:forEach>

            </select>

            <button type="submit"
                    class="bg-blue-600 hover:bg-blue-700 text-white font-medium py-2 px-5 rounded-lg transition">
                Add Category
            </button>

        </form>

        <a href="/" class="text-blue-600 hover:text-blue-800 hover:underline mt-6 inline-block">
            Go Home
        </a>

    </div>

</body>
</html>


<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Category Details</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-slate-100 min-h-screen text-slate-800 p-8">

    <div class="max-w-2xl mx-auto bg-white rounded-xl shadow-md p-8">

        <h1 class="text-3xl font-bold text-blue-700 mb-6">
            <c:out value="${category.name}"/>
        </h1>

        <h2 class="text-xl font-semibold text-slate-700 mb-4">
            Products in this Category
        </h2>

        <div class="mb-6">
            <c:choose>
                <c:when test="${not empty category.products}">
                    <c:forEach var="product" items="${category.products}">
                        <p class="mb-3">
                            <a href="/products/${product.id}"
                               class="text-blue-600 hover:text-blue-800 hover:underline font-medium">
                                <c:out value="${product.name}"/>
                            </a>
                        </p>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <p class="text-slate-500">
                        No products have been added to this category yet.
                    </p>
                </c:otherwise>
            </c:choose>
        </div>

        <hr class="border-slate-200 my-6">

        <h2 class="text-xl font-semibold text-slate-700 mb-4">
            Add a Product
        </h2>

        <form action="/categories/${category.id}/addProduct" method="post"
              class="flex flex-col gap-4">

            <label for="productId" class="font-medium">
                Select a Product:
            </label>

            <select name="productId" id="productId" required
                    class="border border-slate-300 rounded-lg p-2 focus:outline-none focus:ring-2 focus:ring-blue-400">

                <c:forEach var="product" items="${products}">
                    <option value="${product.id}">
                        <c:out value="${product.name}"/>
                    </option>
                </c:forEach>

            </select>

            <button type="submit"
                    class="bg-blue-600 hover:bg-blue-700 text-white font-medium py-2 px-5 rounded-lg transition">
                Add Product
            </button>

        </form>

        <a href="/" class="text-blue-600 hover:text-blue-800 hover:underline mt-6 inline-block">
            Go Home
        </a>

    </div>

</body>
</html>

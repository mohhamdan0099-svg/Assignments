
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Book Details</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="min-h-screen bg-slate-100 text-slate-800">

    <div class="max-w-3xl mx-auto px-6 py-12">

        <div class="bg-white rounded-xl shadow-sm border border-slate-200 p-8">

            <a href="/books"
               class="text-blue-600 hover:text-blue-800 font-medium text-sm">
                ← Back to the shelves
            </a>

            <h1 class="text-3xl font-bold text-blue-700 mt-6 mb-6">
                ${book.title}
            </h1>

            <div class="bg-blue-50 border border-blue-100 rounded-lg p-5 mb-6">

                <p class="text-slate-700 leading-relaxed">
                    <strong class="text-slate-900">${book.user.name}</strong>
                    read
                    <strong class="text-slate-900">${book.title}</strong>
                    by
                    <strong class="text-slate-900">${book.author}</strong>.
                </p>

            </div>

            <h2 class="text-lg font-semibold text-slate-800 mb-3">
                Here are ${book.user.name}'s thoughts:
            </h2>

            <div class="bg-slate-50 border border-slate-200 rounded-lg p-5 mb-8">
                <p class="text-slate-700 leading-relaxed whitespace-pre-wrap">
                    ${book.thoughts}
                </p>
            </div>

            <c:if test="${sessionScope.userId == book.user.id}">

                <div class="flex items-center gap-3 border-t border-slate-200 pt-6">

                    <a href="/books/${book.id}/edit"
                       class="bg-blue-600 hover:bg-blue-700 text-white font-medium px-5 py-2 rounded-lg transition">
                        Edit
                    </a>

                    <form action="/books/${book.id}/delete" method="POST">
                        <button type="submit"
                                class="bg-red-500 hover:bg-red-600 text-white font-medium px-5 py-2 rounded-lg transition">
                            Delete
                        </button>
                    </form>

                </div>

            </c:if>

        </div>

    </div>

</body>
</html>

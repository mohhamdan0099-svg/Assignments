

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Book Club</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="min-h-screen bg-slate-100 text-slate-800">

    <div class="bg-white shadow-sm border-b border-slate-200">
        <div class="max-w-6xl mx-auto px-6 py-5 flex flex-col sm:flex-row justify-between items-center gap-4">

            <div>
                <h1 class="text-3xl font-bold text-blue-800">
                    Welcome, ${user.name}
                </h1>
                <p class="text-slate-500 mt-1">
                    Your community bookshelf
                </p>
            </div>

            <a href="/logout"
                class="bg-slate-700 hover:bg-slate-800 text-white px-5 py-2 rounded-lg transition">
                Logout
            </a>

        </div>
    </div>

    <div class="max-w-6xl mx-auto px-6 py-10">

        <div class="flex flex-col sm:flex-row justify-between sm:items-center gap-4 mb-6">

            <div>
                <h2 class="text-2xl font-bold text-slate-800">
                    Books from everyone's shelves
                </h2>
                <p class="text-slate-500 mt-1">
                    Explore books shared by the community.
                </p>
            </div>

            <a href="/books/new"
                class="inline-block bg-blue-600 hover:bg-blue-700 text-white font-semibold px-5 py-3 rounded-lg transition text-center">
                + Add a Book to my shelf!
            </a>

        </div>

        <div class="bg-white rounded-xl shadow-md border border-slate-200 overflow-hidden">

            <table class="w-full text-left">

                <thead class="bg-blue-700 text-white">
                    <tr>
                        <th class="px-6 py-4 font-semibold">ID</th>
                        <th class="px-6 py-4 font-semibold">Title</th>
                        <th class="px-6 py-4 font-semibold">Author Name</th>
                        <th class="px-6 py-4 font-semibold">Posted By</th>
                    </tr>
                </thead>

                <tbody class="divide-y divide-slate-200">

                    <c:forEach items="${books}" var="book">

                        <tr class="hover:bg-blue-50 transition">

                            <td class="px-6 py-4 text-slate-500">
                                ${book.id}
                            </td>

                            <td class="px-6 py-4">
                                <a href="/books/${book.id}"
                                    class="text-blue-700 font-semibold hover:text-blue-900 hover:underline">
                                    ${book.title}
                                </a>
                            </td>

                            <td class="px-6 py-4">
                                ${book.author}
                            </td>

                            <td class="px-6 py-4 text-slate-600">
                                ${book.user.name}
                            </td>

                        </tr>

                    </c:forEach>

                </tbody>

            </table>

        </div>

    </div>

</body>
</html>


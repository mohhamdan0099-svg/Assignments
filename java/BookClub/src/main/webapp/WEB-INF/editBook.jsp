
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Book</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="min-h-screen bg-slate-100 text-slate-800">

    <div class="max-w-2xl mx-auto px-6 py-12">

        <div class="bg-white rounded-xl shadow-sm border border-slate-200 p-8">

            <h1 class="text-3xl font-bold text-blue-700 mb-3">
                Change Your Entry
            </h1>

            <a href="/books"
               class="text-blue-600 hover:text-blue-800 text-sm font-medium">
                ← Back to the shelves
            </a>

            <form:form action="/books/${book.id}/edit"
                       method="post"
                       modelAttribute="book"
                       cssClass="mt-8 space-y-6">

                <div>
                    <form:label path="title"
                                cssClass="block text-sm font-medium text-slate-700 mb-2">
                        Title:
                    </form:label>

                    <form:input path="title"
                                cssClass="w-full border border-slate-300 rounded-lg px-4 py-2 focus:outline-none focus:ring-2 focus:ring-blue-400 focus:border-blue-400"/>

                    <form:errors path="title"
                                 cssClass="text-red-500 text-sm mt-1 block"/>
                </div>

                <div>
                    <form:label path="author"
                                cssClass="block text-sm font-medium text-slate-700 mb-2">
                        Author:
                    </form:label>

                    <form:input path="author"
                                cssClass="w-full border border-slate-300 rounded-lg px-4 py-2 focus:outline-none focus:ring-2 focus:ring-blue-400 focus:border-blue-400"/>

                    <form:errors path="author"
                                 cssClass="text-red-500 text-sm mt-1 block"/>
                </div>

                <div>
                    <form:label path="thoughts"
                                cssClass="block text-sm font-medium text-slate-700 mb-2">
                        My thoughts:
                    </form:label>

                    <form:textarea path="thoughts"
                                   rows="4"
                                   cssClass="w-full border border-slate-300 rounded-lg px-4 py-3 focus:outline-none focus:ring-2 focus:ring-blue-400 focus:border-blue-400"/>

                    <form:errors path="thoughts"
                                 cssClass="text-red-500 text-sm mt-1 block"/>
                </div>

                <button type="submit"
                        class="w-full bg-blue-600 hover:bg-blue-700 text-white font-semibold py-3 rounded-lg transition">
                    Update Book
                </button>

            </form:form>

        </div>

    </div>

</body>
</html>

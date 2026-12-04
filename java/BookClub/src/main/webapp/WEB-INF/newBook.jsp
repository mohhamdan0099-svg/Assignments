
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add a Book</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="min-h-screen bg-slate-100 text-slate-800">

    <div class="max-w-2xl mx-auto px-6 py-12">

        <div class="bg-white p-8 rounded-xl shadow-md border border-slate-200">

            <h1 class="text-3xl font-bold text-blue-800 mb-2">
                Add a Book to Your Shelf!
            </h1>

            <p class="text-slate-500 mb-6">
                Share a book and your thoughts with the community.
            </p>

            <a href="/books"
                class="inline-block text-blue-600 hover:text-blue-800 hover:underline mb-8">
                ← Back to the shelves
            </a>

            <form:form action="/books" method="post" modelAttribute="book">

                <div class="mb-5">
                    <form:label path="title"
                        class="block text-sm font-semibold mb-2">
                        Title
                    </form:label>

                    <form:input path="title"
                        class="w-full border border-slate-300 rounded-lg px-4 py-3 focus:outline-none focus:ring-2 focus:ring-blue-400"/>

                    <form:errors path="title"
                        cssClass="text-red-500 text-sm mt-1 block"/>
                </div>

                <div class="mb-5">
                    <form:label path="author"
                        class="block text-sm font-semibold mb-2">
                        Author
                    </form:label>

                    <form:input path="author"
                        class="w-full border border-slate-300 rounded-lg px-4 py-3 focus:outline-none focus:ring-2 focus:ring-blue-400"/>

                    <form:errors path="author"
                        cssClass="text-red-500 text-sm mt-1 block"/>
                </div>

                <div class="mb-6">
                    <form:label path="thoughts"
                        class="block text-sm font-semibold mb-2">
                        My thoughts
                    </form:label>

                    <form:textarea path="thoughts" rows="5"
                        class="w-full border border-slate-300 rounded-lg px-4 py-3 focus:outline-none focus:ring-2 focus:ring-blue-400 resize-y"/>

                    <form:errors path="thoughts"
                        cssClass="text-red-500 text-sm mt-1 block"/>
                </div>

                <button type="submit"
                    class="w-full bg-blue-600 hover:bg-blue-700 text-white font-semibold py-3 rounded-lg transition">
                    Submit
                </button>

            </form:form>

        </div>

    </div>

</body>
</html>


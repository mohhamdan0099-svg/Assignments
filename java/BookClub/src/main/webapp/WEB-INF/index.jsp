

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Book Club</title>
<script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="min-h-screen bg-slate-100 text-slate-800">

    <div class="text-center py-10">
        <h1 class="text-4xl font-bold text-blue-800">Book Club</h1>
        <p class="text-slate-500 mt-2">
            A place for friends to share thoughts on books
        </p>
    </div>

    <div class="max-w-5xl mx-auto px-6 pb-12 grid grid-cols-1 md:grid-cols-2 gap-8">

        <!-- Registration Form -->
        <div class="bg-white p-8 rounded-xl shadow-md border border-slate-200">

            <h2 class="text-2xl font-semibold text-blue-700 mb-6">
                Register
            </h2>

            <form:form action="/register" method="POST" modelAttribute="user">

                <div class="mb-4">
                    <form:label path="name" class="block text-sm font-medium mb-1">
                        Name
                    </form:label>
                    <form:input path="name"
                        class="w-full border border-slate-300 rounded-lg px-3 py-2 focus:outline-none focus:ring-2 focus:ring-blue-400"/>
                    <form:errors path="name" cssClass="text-red-500 text-sm"/>
                </div>

                <div class="mb-4">
                    <form:label path="email" class="block text-sm font-medium mb-1">
                        Email
                    </form:label>
                    <form:input path="email"
                        class="w-full border border-slate-300 rounded-lg px-3 py-2 focus:outline-none focus:ring-2 focus:ring-blue-400"/>
                    <form:errors path="email" cssClass="text-red-500 text-sm"/>
                </div>

                <div class="mb-4">
                    <form:label path="password" class="block text-sm font-medium mb-1">
                        Password
                    </form:label>
                    <form:password path="password"
                        class="w-full border border-slate-300 rounded-lg px-3 py-2 focus:outline-none focus:ring-2 focus:ring-blue-400"/>
                    <form:errors path="password" cssClass="text-red-500 text-sm"/>
                </div>

                <div class="mb-6">
                    <form:label path="confirm" class="block text-sm font-medium mb-1">
                        Confirm Password
                    </form:label>
                    <form:password path="confirm"
                        class="w-full border border-slate-300 rounded-lg px-3 py-2 focus:outline-none focus:ring-2 focus:ring-blue-400"/>
                    <form:errors path="confirm" cssClass="text-red-500 text-sm"/>
                </div>

                <button type="submit"
                    class="w-full bg-blue-600 hover:bg-blue-700 text-white font-semibold py-2 rounded-lg transition">
                    Register
                </button>

            </form:form>
        </div>

        <!-- Login Form -->
        <div class="bg-white p-8 rounded-xl shadow-md border border-slate-200">

            <h2 class="text-2xl font-semibold text-blue-700 mb-6">
                Login
            </h2>

            <form:form action="/login" method="POST" modelAttribute="login">

                <div class="mb-4">
                    <form:label path="email" class="block text-sm font-medium mb-1">
                        Email
                    </form:label>
                    <form:input path="email"
                        class="w-full border border-slate-300 rounded-lg px-3 py-2 focus:outline-none focus:ring-2 focus:ring-blue-400"/>
                    <form:errors path="email" cssClass="text-red-500 text-sm"/>
                </div>

                <div class="mb-6">
                    <form:label path="password" class="block text-sm font-medium mb-1">
                        Password
                    </form:label>
                    <form:password path="password"
                        class="w-full border border-slate-300 rounded-lg px-3 py-2 focus:outline-none focus:ring-2 focus:ring-blue-400"/>
                    <form:errors path="password" cssClass="text-red-500 text-sm"/>
                </div>

                <button type="submit"
                    class="w-full bg-slate-700 hover:bg-slate-800 text-white font-semibold py-2 rounded-lg transition">
                    Login
                </button>

            </form:form>
        </div>

    </div>

</body>
</html>

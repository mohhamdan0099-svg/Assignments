
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login and Registration</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="min-h-screen bg-gradient-to-br from-slate-100 via-blue-50 to-indigo-100 flex items-center justify-center p-6">

    <div class="w-full max-w-5xl">

        <!-- Page Heading -->
        <div class="text-center mb-10">
            <h1 class="text-4xl font-bold text-slate-800 mb-3">
                Welcome Back!
            </h1>
            <p class="text-slate-500">
                Login to your account or create a new one.
            </p>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-2 gap-8">

            <!-- LOGIN CARD -->
            <div class="bg-white rounded-2xl shadow-xl p-8">

                <h2 class="text-2xl font-bold text-slate-800 mb-2">
                    Login
                </h2>

                <p class="text-slate-500 text-sm mb-8">
                    Welcome back! Please enter your details.
                </p>

                <form:form action="/login" method="post" modelAttribute="newLogin">

                    <div class="mb-6">
                        <form:label path="email"
                            class="block text-sm font-semibold text-slate-700 mb-2">
                            Email
                        </form:label>

                        <form:errors path="email"
                            cssClass="text-red-500 text-sm block mb-2"/>

                        <form:input path="email"
                            class="w-full px-4 py-3 border border-slate-200 rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition"
                            placeholder="Enter your email"/>
                    </div>

                    <div class="mb-8">
                        <form:label path="password"
                            class="block text-sm font-semibold text-slate-700 mb-2">
                            Password
                        </form:label>

                        <form:errors path="password"
                            cssClass="text-red-500 text-sm block mb-2"/>

                        <form:password path="password"
                            class="w-full px-4 py-3 border border-slate-200 rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition"
                            placeholder="Enter your password"/>
                    </div>

                    <button type="submit"
                        class="w-full bg-blue-600 hover:bg-blue-700 text-white font-semibold py-3 rounded-xl transition duration-200 shadow-md hover:shadow-lg">
                        Login
                    </button>

                </form:form>
            </div>


            <!-- REGISTRATION CARD -->
            <div class="bg-white rounded-2xl shadow-xl p-8">

                <h2 class="text-2xl font-bold text-slate-800 mb-2">
                    Create Account
                </h2>

                <p class="text-slate-500 text-sm mb-8">
                    Join us today! Fill in your details below.
                </p>

                <form:form action="/register" method="post" modelAttribute="newUser">

                    <div class="mb-5">
                        <form:label path="userName"
                            class="block text-sm font-semibold text-slate-700 mb-2">
                            Username
                        </form:label>

                        <form:errors path="userName"
                            cssClass="text-red-500 text-sm block mb-2"/>

                        <form:input path="userName"
                            class="w-full px-4 py-3 border border-slate-200 rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition"
                            placeholder="Choose a username"/>
                    </div>

                    <div class="mb-5">
                        <form:label path="email"
                            class="block text-sm font-semibold text-slate-700 mb-2">
                            Email
                        </form:label>

                        <form:errors path="email"
                            cssClass="text-red-500 text-sm block mb-2"/>

                        <form:input path="email"
                            class="w-full px-4 py-3 border border-slate-200 rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition"
                            placeholder="Enter your email"/>
                    </div>

                    <div class="mb-5">
                        <form:label path="password"
                            class="block text-sm font-semibold text-slate-700 mb-2">
                            Password
                        </form:label>

                        <form:errors path="password"
                            cssClass="text-red-500 text-sm block mb-2"/>

                        <form:password path="password"
                            class="w-full px-4 py-3 border border-slate-200 rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition"
                            placeholder="Create a password"/>
                    </div>

                    <div class="mb-8">
                        <form:label path="confirm"
                            class="block text-sm font-semibold text-slate-700 mb-2">
                            Confirm Password
                        </form:label>

                        <form:errors path="confirm"
                            cssClass="text-red-500 text-sm block mb-2"/>

                        <form:password path="confirm"
                            class="w-full px-4 py-3 border border-slate-200 rounded-xl focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent transition"
                            placeholder="Confirm your password"/>
                    </div>

                    <button type="submit"
                        class="w-full bg-blue-600 hover:bg-blue-700 text-white font-semibold py-3 rounded-xl transition duration-200 shadow-md hover:shadow-lg">
                        Create Account
                    </button>

                </form:form>
            </div>

        </div>

        <p class="text-center text-slate-400 text-sm mt-8">
            Secure authentication · Simple registration
        </p>

    </div>

</body>
</html>

 
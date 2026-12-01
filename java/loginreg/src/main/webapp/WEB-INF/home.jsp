
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ page isErrorPage="true" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="min-h-screen bg-gradient-to-br from-slate-100 via-blue-50 to-indigo-100 flex items-center justify-center p-6">

    <div class="w-full max-w-lg bg-white rounded-2xl shadow-xl p-10 text-center">

        <!-- Welcome Icon -->
        <div class="w-20 h-20 bg-blue-100 text-blue-600 rounded-full flex items-center justify-center mx-auto mb-6">
            <svg xmlns="http://www.w3.org/2000/svg"
                 class="w-10 h-10"
                 fill="none"
                 viewBox="0 0 24 24"
                 stroke="currentColor"
                 stroke-width="1.8">
                <path stroke-linecap="round" stroke-linejoin="round"
                      d="M5.121 17.804A9 9 0 1118.88 17.8M12 12a3 3 0 100-6 3 3 0 000 6zm-7 7a7 7 0 0114 0"/>
            </svg>
        </div>

        <!-- Welcome Message -->
        <h1 class="text-3xl font-bold text-slate-800 mb-3">
            Welcome, <span class="text-blue-600"><c:out value="${user.userName}"/></span>!
        </h1>

        <p class="text-slate-500 text-base mb-8">
            You are successfully logged in.
        </p>

        <!-- User Information -->
        <div class="bg-slate-50 border border-slate-100 rounded-xl p-5 mb-8 text-left">
            <p class="text-sm text-slate-400 font-medium mb-2">YOUR ACCOUNT</p>

            <p class="text-slate-700 font-medium">
                Email address
            </p>

            <p class="text-slate-500 text-sm mt-1 break-all">
                <c:out value="${user.email}"/>
            </p>
        </div>

        <!-- Logout Button -->
        <a href="/logout"
           class="block w-full bg-blue-600 hover:bg-blue-700 text-white font-semibold py-3 px-6 rounded-xl transition duration-200 shadow-md hover:shadow-lg">
            Log Out
        </a>

    </div>

</body>
</html>

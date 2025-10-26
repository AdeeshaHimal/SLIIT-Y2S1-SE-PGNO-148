<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <link rel="preconnect" href="https://fonts.gstatic.com/" crossorigin/>
    <link href="https://fonts.googleapis.com/css2?display=swap&family=Plus+Jakarta+Sans:wght@400;500;600;700;800" rel="stylesheet"/>
    <title>Movie House Admin - Seat Management</title>
    <script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
    <script>
        tailwind.config = {
            darkMode: "class",
            theme: {
                extend: {
                    colors: {
                        primary: "#dc2626",
                        "blood-red": "#dc2626",
                        "background-light": "#f8f6f6",
                        "background-dark": "#211111",
                    },
                    fontFamily: { display: ["Plus Jakarta Sans"] },
                },
            },
        };
    </script>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined" rel="stylesheet"/>
</head>
<body class="bg-background-light dark:bg-background-dark font-display text-zinc-900 dark:text-zinc-100">

<div class="flex min-h-screen">

    <!-- Sidebar -->
    <aside class="w-64 bg-white border-r border-gray-300 shadow-lg">
        <div class="flex h-16 items-center justify-center border-b border-gray-300 bg-black">
            <div class="flex items-center gap-3">
                <svg class="h-8 w-8 text-red-600" fill="none" viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg">
                    <path d="M36.7 44c-2.7 0-5.1-4.2-6.3-10.3C29.1 39.8 26.7 44 24 44s-5.1-4.2-6.4-10.3C16.4 39.8 14 44 11.3 44 7.3 44 4 35 4 24S7.3 4 11.3 4c2.7 0 5.1 4.2 6.4 10.3C18.9 8.2 21.3 4 24 4c2.7 0 5.1 4.2 6.4 10.3C31.6 8.2 34 4 36.7 4 40.7 4 44 13 44 24s-3.3 20-7.3 20Z" fill="currentColor"></path>
                </svg>
                <h1 class="text-xl font-bold text-white">Movie House</h1>
            </div>
        </div>
        <nav class="p-4">
            <ul class="space-y-2">
                <li><a href="${pageContext.request.contextPath}/admin" class="flex items-center gap-3 px-4 py-3 text-gray-700 hover:bg-gray-100 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">dashboard</span>Dashboard</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/users" class="flex items-center gap-3 px-4 py-3 text-gray-700 hover:bg-gray-100 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">group</span>Users</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/movies" class="flex items-center gap-3 px-4 py-3 text-gray-700 hover:bg-gray-100 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">movie</span>Movies</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/seats" class="flex items-center gap-3 px-4 py-3 bg-red-600 text-white rounded-lg font-semibold shadow-md">
                    <span class="material-symbols-outlined text-lg">event_seat</span>Seats</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/bookings" class="flex items-center gap-3 px-4 py-3 text-gray-700 hover:bg-gray-100 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">confirmation_number</span>Bookings</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/food" class="flex items-center gap-3 px-4 py-3 text-gray-700 hover:bg-gray-100 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">restaurant</span>Food</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/feedback" class="flex items-center gap-3 px-4 py-3 text-gray-700 hover:bg-gray-100 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">feedback</span>Feedback</a></li>
            </ul>
        </nav>
    </aside>

    <!-- Main Content -->
    <div class="flex-1 flex flex-col">
        <!-- Header -->
        <header class="flex h-16 items-center justify-between border-b border-gray-800 px-6 bg-black shadow-lg">
            <h2 class="text-2xl font-bold text-white">Seat Management</h2>
            <div class="flex items-center gap-4">
                <div class="flex flex-col items-end">
                    <span class="text-sm font-semibold text-gray-200">${loggedInUser.name}</span>
                    <span class="text-xs text-gray-400">${loggedInUser.role}</span>
                </div>
                <a href="${pageContext.request.contextPath}/logout" class="text-red-400 hover:text-red-500 text-sm">Logout</a>
            </div>
        </header>

        <!-- Main Body -->
        <main class="flex-1 p-6">
            <div class="flex flex-wrap items-center justify-between gap-3 mb-6">
                <h3 class="text-xl font-bold">Seat Layouts</h3>
                <a href="${pageContext.request.contextPath}/admin/seats/layouts/add" class="bg-green-600 hover:bg-green-700 text-white font-medium px-4 py-2 rounded-md flex items-center gap-1">
                    <span class="material-symbols-outlined text-base">add</span>Create Layout
                </a>
            </div>

            <!-- Alerts -->
            <c:if test="${not empty success}">
                <div class="mb-4 p-3 rounded bg-green-100 text-green-800">${success}</div>
            </c:if>
            <c:if test="${not empty error}">
                <div class="mb-4 p-3 rounded bg-red-100 text-red-800">${error}</div>
            </c:if>

            <!-- Layouts -->
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
                <c:forEach var="layout" items="${layouts}">
                    <div class="bg-white p-6 rounded-xl border border-gray-300 shadow-lg">
                        <h3 class="font-bold text-lg mb-3">${layout.layoutName}</h3>

                        <c:if test="${not empty layout.description}">
                            <p class="text-gray-600 text-sm mb-3">${layout.description}</p>
                        </c:if>

                        <!-- Layout Details -->
                        <div class="grid grid-cols-2 gap-4 mb-3 text-sm">
                            <div>
                                <span class="font-semibold">Rows:</span> ${layout.rows}
                            </div>
                            <div>
                                <span class="font-semibold">Columns:</span> ${layout.columns}
                            </div>
                            <div>
                                <span class="font-semibold">Total Seats:</span> ${layout.totalSeats}
                            </div>
                        </div>

                        <!-- Seat Categories -->
                        <c:if test="${not empty layout.seatCategories}">
                            <div class="mb-3">
                                <h4 class="font-semibold text-sm mb-2">Categories & Prices:</h4>
                                <ul class="text-sm space-y-1">
                                    <c:forEach var="cat" items="${layout.seatCategories}">
                                        <li class="flex justify-between items-center">
                                            <span>${cat.categoryName}</span>
                                            <span class="bg-green-100 text-green-800 px-2 py-1 rounded text-xs font-bold">LKR ${cat.priceLKR}</span>
                                        </li>
                                    </c:forEach>
                                </ul>
                            </div>
                        </c:if>

                        <!-- Seat Grid Preview -->
                        <div class="mb-4 p-3 bg-gray-100 rounded-lg border border-gray-200">
                            <div class="text-xs text-gray-500 mb-2 text-center font-medium">Screen</div>
                            <div class="grid gap-1 justify-center" style="grid-template-columns: repeat(${layout.columns}, 1fr);">
                                <c:forEach var="i" begin="1" end="${layout.totalSeats}">
                                    <div class="w-4 h-4 bg-gray-400 rounded-sm"></div>
                                </c:forEach>
                            </div>
                        </div>

                        <!-- Actions -->
                        <div class="flex gap-2">
                            <a href="${pageContext.request.contextPath}/admin/seats/layouts/edit/${layout.layoutId}"
                               class="flex-1 bg-blue-600 hover:bg-blue-700 text-white px-3 py-2 rounded text-sm text-center flex items-center justify-center gap-1">
                                <span class="material-symbols-outlined text-sm">edit</span>Edit
                            </a>
                            <a href="${pageContext.request.contextPath}/admin/seats/layouts/delete/${layout.layoutId}"
                               class="flex-1 bg-red-600 hover:bg-red-700 text-white px-3 py-2 rounded text-sm text-center flex items-center justify-center gap-1"
                               onclick="return confirm('Are you sure you want to delete this layout?')">
                                <span class="material-symbols-outlined text-sm">delete</span>Delete
                            </a>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </main>
    </div>
</div>
</body>
</html>




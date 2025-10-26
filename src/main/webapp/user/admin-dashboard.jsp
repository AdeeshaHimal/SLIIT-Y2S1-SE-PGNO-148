<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <link rel="preconnect" href="https://fonts.gstatic.com/" crossorigin/>
    <link href="https://fonts.googleapis.com/css2?display=swap&family=Plus+Jakarta+Sans:wght@400;500;600;700;800" rel="stylesheet"/>
    <title>Movie House Admin - Dashboard</title>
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
    <aside class="w-64 flex-shrink-0 bg-white dark:bg-zinc-800 border-r border-zinc-300 dark:border-zinc-700 shadow-lg">
        <div class="flex h-16 items-center justify-center border-b border-zinc-300 dark:border-zinc-700 bg-black">
            <div class="flex items-center gap-3">
                <svg class="h-8 w-8 text-blood-red" fill="none" viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg">
                    <path d="M36.7 44c-2.7 0-5.1-4.2-6.3-10.3C29.1 39.8 26.7 44 24 44s-5.1-4.2-6.4-10.3C16.4 39.8 14 44 11.3 44 7.3 44 4 35 4 24S7.3 4 11.3 4c2.7 0 5.1 4.2 6.4 10.3C18.9 8.2 21.3 4 24 4c2.7 0 5.1 4.2 6.4 10.3C31.6 8.2 34 4 36.7 4 40.7 4 44 13 44 24s-3.3 20-7.3 20Z" fill="currentColor"></path>
                </svg>
                <h1 class="text-xl font-bold text-white">Movie House</h1>
            </div>
        </div>
        <nav class="p-4">
            <ul class="space-y-2">
                <li><a href="/admin" class="flex items-center gap-3 px-4 py-3 bg-blood-red text-white rounded-lg font-semibold shadow-md">
                    <span class="material-symbols-outlined text-lg">dashboard</span>Dashboard</a></li>
                <li><a href="/admin/users" class="flex items-center gap-3 px-4 py-3 text-zinc-700 dark:text-zinc-300 hover:bg-zinc-100 dark:hover:bg-zinc-700 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">group</span>Users</a></li>
                <li><a href="/admin/movies" class="flex items-center gap-3 px-4 py-3 text-zinc-700 dark:text-zinc-300 hover:bg-zinc-100 dark:hover:bg-zinc-700 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">movie</span>Movies</a></li>
                <li><a href="/admin/seats" class="flex items-center gap-3 px-4 py-3 text-zinc-700 dark:text-zinc-300 hover:bg-zinc-100 dark:hover:bg-zinc-700 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">event_seat</span>Seats</a></li>
                <li><a href="/admin/bookings" class="flex items-center gap-3 px-4 py-3 text-zinc-700 dark:text-zinc-300 hover:bg-zinc-100 dark:hover:bg-zinc-700 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">confirmation_number</span>Bookings</a></li>
                <li><a href="/admin/food" class="flex items-center gap-3 px-4 py-3 text-zinc-700 dark:text-zinc-300 hover:bg-zinc-100 dark:hover:bg-zinc-700 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">restaurant</span>Food</a></li>
                <li><a href="/admin/feedback" class="flex items-center gap-3 px-4 py-3 text-zinc-700 dark:text-zinc-300 hover:bg-zinc-100 dark:hover:bg-zinc-700 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">feedback</span>Feedback</a></li>
            </ul>
        </nav>
    </aside>

    <!-- Main Content -->
    <div class="flex flex-1 flex-col">
        <header class="flex h-16 items-center justify-between border-b border-zinc-800 px-6 bg-black shadow-lg">
            <h2 class="text-2xl font-bold text-white">Admin Dashboard</h2>
            <div class="flex items-center gap-4">
                <div class="flex flex-col items-end">
                    <span class="text-sm font-semibold text-zinc-200">${loggedInUser.name}</span>
                    <span class="text-xs text-zinc-400">${loggedInUser.role}</span>
                </div>
                <a href="${pageContext.request.contextPath}/logout" class="text-red-400 hover:text-red-500 text-sm">Logout</a>
            </div>
        </header>

        <!-- Main Body -->
        <main class="flex-1 p-6">
            <!-- Welcome Section -->
            <div class="mb-8">
                <h1 class="text-3xl font-bold text-zinc-900 dark:text-zinc-100 mb-2">Welcome back, ${loggedInUser.name}!</h1>
                <p class="text-zinc-600 dark:text-zinc-400">Manage your movie reservation system from this dashboard.</p>
            </div>

            <!-- Quick Stats -->
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
                <!-- Total Users -->
                <div class="bg-white dark:bg-zinc-800 p-6 rounded-xl shadow-md border border-zinc-200 dark:border-zinc-700">
                    <div class="flex items-center justify-between">
                        <div>
                            <p class="text-sm font-medium text-zinc-600 dark:text-zinc-400">Total Users</p>
                            <p class="text-2xl font-bold text-zinc-900 dark:text-zinc-100">${totalUsers}</p>
                        </div>
                        <div class="p-3 bg-blue-100 dark:bg-blue-900 rounded-full">
                            <span class="material-symbols-outlined text-blue-600 dark:text-blue-400">group</span>
                        </div>
                    </div>
                </div>

                <!-- Total Movies -->
                <div class="bg-white dark:bg-zinc-800 p-6 rounded-xl shadow-md border border-zinc-200 dark:border-zinc-700">
                    <div class="flex items-center justify-between">
                        <div>
                            <p class="text-sm font-medium text-zinc-600 dark:text-zinc-400">Total Movies</p>
                            <p class="text-2xl font-bold text-zinc-900 dark:text-zinc-100">${totalMovies}</p>
                        </div>
                        <div class="p-3 bg-green-100 dark:bg-green-900 rounded-full">
                            <span class="material-symbols-outlined text-green-600 dark:text-green-400">movie</span>
                        </div>
                    </div>
                </div>

                <!-- Total Bookings -->
                <div class="bg-white dark:bg-zinc-800 p-6 rounded-xl shadow-md border border-zinc-200 dark:border-zinc-700">
                    <div class="flex items-center justify-between">
                        <div>
                            <p class="text-sm font-medium text-zinc-600 dark:text-zinc-400">Total Bookings</p>
                            <p class="text-2xl font-bold text-zinc-900 dark:text-zinc-100">${totalBookings}</p>
                        </div>
                        <div class="p-3 bg-yellow-100 dark:bg-yellow-900 rounded-full">
                            <span class="material-symbols-outlined text-yellow-600 dark:text-yellow-400">confirmation_number</span>
                        </div>
                    </div>
                </div>

                <!-- Total Revenue -->
                <div class="bg-white dark:bg-zinc-800 p-6 rounded-xl shadow-md border border-zinc-200 dark:border-zinc-700">
                    <div class="flex items-center justify-between">
                        <div>
                            <p class="text-sm font-medium text-zinc-600 dark:text-zinc-400">Revenue</p>
                            <p class="text-2xl font-bold text-zinc-900 dark:text-zinc-100">LKR ${totalRevenue}</p>
                        </div>
                        <div class="p-3 bg-red-100 dark:bg-red-900 rounded-full">
                            <span class="material-symbols-outlined text-red-600 dark:text-red-400">attach_money</span>
                        </div>
                    </div>
                </div>
            </div>


            <!-- Quick Actions -->
            <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
                <div class="bg-white dark:bg-zinc-800 p-6 rounded-xl shadow-md border border-zinc-200 dark:border-zinc-700">
                    <h3 class="text-lg font-semibold text-zinc-900 dark:text-zinc-100 mb-4">Quick Actions</h3>
                    <div class="space-y-3">
                        <a href="/admin/movies/add" class="flex items-center gap-3 p-3 bg-zinc-50 dark:bg-zinc-700 rounded-lg hover:bg-zinc-100 dark:hover:bg-zinc-600 transition-colors">
                            <span class="material-symbols-outlined text-blood-red">add</span>
                            <span class="font-medium">Add New Movie</span>
                        </a>
                        <a href="/admin/users/create" class="flex items-center gap-3 p-3 bg-zinc-50 dark:bg-zinc-700 rounded-lg hover:bg-zinc-100 dark:hover:bg-zinc-600 transition-colors">
                            <span class="material-symbols-outlined text-blood-red">person_add</span>
                            <span class="font-medium">Create User</span>
                        </a>
                        <a href="/admin/seats/layouts/add" class="flex items-center gap-3 p-3 bg-zinc-50 dark:bg-zinc-700 rounded-lg hover:bg-zinc-100 dark:hover:bg-zinc-600 transition-colors">
                            <span class="material-symbols-outlined text-blood-red">event_seat</span>
                            <span class="font-medium">Configure Seats</span>
                        </a>
                    </div>
                </div>

                <div class="bg-white dark:bg-zinc-800 p-6 rounded-xl shadow-md border border-zinc-200 dark:border-zinc-700">
                    <h3 class="text-lg font-semibold text-zinc-900 dark:text-zinc-100 mb-4">System Status</h3>
                    <div class="space-y-3">
                        <div class="flex items-center justify-between">
                            <span class="text-zinc-600 dark:text-zinc-400">Database</span>
                            <span class="px-2 py-1 bg-green-100 text-green-800 rounded-full text-xs font-medium">Online</span>
                        </div>
                        <div class="flex items-center justify-between">
                            <span class="text-zinc-600 dark:text-zinc-400">Server</span>
                            <span class="px-2 py-1 bg-green-100 text-green-800 rounded-full text-xs font-medium">Running</span>
                        </div>
                        <div class="flex items-center justify-between">
                            <span class="text-zinc-600 dark:text-zinc-400">Last Backup</span>
                            <span class="text-zinc-600 dark:text-zinc-400">-</span>
                        </div>
                    </div>
                </div>
            </div>
        </main>
    </div>
</div>
</body>
</html>

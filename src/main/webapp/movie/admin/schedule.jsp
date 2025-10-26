<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <link rel="preconnect" href="https://fonts.gstatic.com/" crossorigin/>
    <link href="https://fonts.googleapis.com/css2?display=swap&family=Plus+Jakarta+Sans:wght@400;500;600;700;800" rel="stylesheet"/>
    <title>Movie House Admin - Schedule Management</title>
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
                <li><a href="/admin" class="flex items-center gap-3 px-4 py-3 text-zinc-700 dark:text-zinc-300 hover:bg-zinc-100 dark:hover:bg-zinc-700 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">dashboard</span>Dashboard</a></li>
                <li><a href="/admin/users" class="flex items-center gap-3 px-4 py-3 text-zinc-700 dark:text-zinc-300 hover:bg-zinc-100 dark:hover:bg-zinc-700 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">group</span>Users</a></li>
                <li><a href="/admin/movies" class="flex items-center gap-3 px-4 py-3 bg-blood-red text-white rounded-lg font-semibold shadow-md">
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
        <!-- Header -->
        <header class="flex h-16 items-center justify-between border-b border-zinc-800 px-6 bg-black shadow-lg">
            <h2 class="text-2xl font-bold text-white">Schedule Management</h2>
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
            <div class="flex flex-wrap items-center justify-between gap-3 mb-6">
                <h3 class="text-xl font-bold">Schedules for ${movie.title}</h3>

                <div class="flex items-center justify-between w-full md:w-auto gap-3">
                    <!-- Back Button -->
                    <a href="/admin/movies" class="flex items-center gap-2 rounded-lg border border-zinc-300 dark:border-zinc-600 bg-white dark:bg-zinc-700 px-4 py-2 text-sm font-semibold text-zinc-700 dark:text-zinc-300 hover:bg-zinc-50 dark:hover:bg-zinc-600 transition-colors">
                        <span class="material-symbols-outlined text-base">arrow_back</span>Back to Movies
                    </a>

                    <!-- Sort Dropdown (center) -->
                    <form method="get" action="${pageContext.request.contextPath}/admin/movies/${movie.movieId}/schedules" class="flex items-center gap-2">
                        <label for="sort" class="text-sm font-medium text-zinc-700 dark:text-zinc-300">Sort by:</label>
                        <select name="sort" id="sort" class="rounded-md border border-zinc-300 dark:border-zinc-600 bg-white dark:bg-zinc-800 text-sm px-4 py-2 text-zinc-700 dark:text-zinc-200">
                            <option value="dateAsc" ${param.sort == 'dateAsc' ? 'selected' : ''}>Oldest First</option>
                            <option value="dateDesc" ${param.sort == 'dateDesc' ? 'selected' : ''}>Newest First</option>
                        </select>
                        <button type="submit" class="bg-red-600 hover:bg-red-700 text-white font-medium text-sm px-4 py-2 rounded-md">
                            Sort
                        </button>
                    </form>

                    <!-- Add Button -->
                    <a href="/admin/movies/${movie.movieId}/schedules/add" class="bg-green-600 hover:bg-green-700 text-white font-medium px-4 py-2 rounded-md flex items-center gap-1">
                        <span class="material-symbols-outlined text-base">add</span>Add Schedule
                    </a>
                </div>
            </div>

            <!-- Schedule Table -->
            <div class="overflow-hidden rounded-xl border border-zinc-300 bg-white dark:bg-zinc-900 shadow-lg">
                <table class="w-full text-sm">
                    <thead class="bg-zinc-100 dark:bg-zinc-800 border-b border-zinc-300 dark:border-zinc-700">
                    <tr>
                        <th class="px-4 py-3 text-left font-semibold">Date</th>
                        <th class="px-4 py-3 text-left font-semibold">Time</th>
                        <th class="px-4 py-3 text-left font-semibold">Theater</th>
                        <th class="px-4 py-3 text-left font-semibold">Experience</th>
                        <th class="px-4 py-3 text-left font-semibold">Layout</th>
                        <th class="px-4 py-3 text-left font-semibold">Actions</th>
                    </tr>
                    </thead>
                    <tbody class="divide-y divide-zinc-300 dark:divide-zinc-700">
                    <c:forEach var="schedule" items="${schedules}">
                        <tr class="bg-white dark:bg-zinc-900 hover:bg-zinc-50 dark:hover:bg-zinc-800/50 transition-colors">
                            <td class="px-4 py-3 font-medium text-zinc-700 dark:text-zinc-300">${schedule.showDate}</td>
                            <td class="px-4 py-3 font-medium text-zinc-700 dark:text-zinc-300">${schedule.showTime}</td>
                            <td class="px-4 py-3 font-medium text-zinc-700 dark:text-zinc-300">${schedule.theater}</td>
                            <td class="px-4 py-3 font-medium text-zinc-700 dark:text-zinc-300">${schedule.experience}</td>
                            <td class="px-4 py-3 font-medium text-zinc-700 dark:text-zinc-300">
                                    ${schedule.layout != null ? schedule.layout.layoutName : 'N/A'}
                            </td>
                            <td class="px-4 py-3 flex flex-col gap-2">
                                <a href="/admin/movies/${movie.movieId}/schedules/edit/${schedule.scheduleId}" class="text-blue-600 hover:underline flex items-center gap-1">
                                    <span class="material-symbols-outlined text-sm">edit</span>Edit
                                </a>
                                <a href="/admin/movies/${movie.movieId}/schedules/delete/${schedule.scheduleId}" onclick="return confirm('Are you sure you want to delete this schedule?')" class="text-red-600 hover:underline flex items-center gap-1">
                                    <span class="material-symbols-outlined text-sm">delete</span>Delete
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty schedules}">
                        <tr>
                            <td colspan="6" class="px-4 py-12 text-center text-zinc-500 dark:text-zinc-400">
                                No schedules found. Add a new schedule to get started.
                            </td>
                        </tr>
                    </c:if>
                    </tbody>
                </table>
            </div>
        </main>
    </div>
</div>
</body>
</html>

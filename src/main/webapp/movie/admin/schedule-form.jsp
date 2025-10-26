<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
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
                    <path d="M36.7 44c-2.7 0-5.1-4.2-6.3-10.3C29.1 39.8 26.7 44 24 44s-5.1-4.2-6.4-10.3C16.4 39.8 14 44 11.3 44 7.3 44 4 35 4 24S7.3 4 11.3 4c2.7 0 5.1 4.2 6.4 10.3C18.9 8.2 21.3 4 24 4c2.7 0 5.1 4.2 6.4 10.3C31.6 8.2 34 4 36.7 4 40.7 4 44 13 44 24s-3.3 20-7.3 20Z" fill="currentColor"/>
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
                    <span class="text-sm font-semibold text-zinc-200">Admin User</span>
                    <span class="text-xs text-zinc-400">Administrator</span>
                </div>
            </div>
        </header>

        <!-- Content -->
        <main class="flex-1 p-6">
            <div class="flex items-center justify-between mb-6">
                <div>
                    <h3 class="text-xl font-bold text-zinc-900 dark:text-white">
                        <c:choose>
                            <c:when test="${schedule.scheduleId != 0}">Edit Schedule Details</c:when>
                            <c:otherwise>Add New Schedule</c:otherwise>
                        </c:choose>
                    </h3>
                    <p class="text-sm text-zinc-600 dark:text-zinc-400 mt-1">For movie: ${schedule.movie.title}</p>
                </div>
                <a href="/admin/movies/${schedule.movie.movieId}/schedules" class="flex items-center gap-2 rounded-lg border border-zinc-300 dark:border-zinc-600 bg-white dark:bg-zinc-700 px-4 py-2.5 text-sm font-semibold text-zinc-700 dark:text-zinc-300 hover:bg-zinc-50 dark:hover:bg-zinc-600 transition-colors">
                    <span class="material-symbols-outlined text-base">arrow_back</span>Back to Schedules
                </a>
            </div>

            <!-- Schedule Form -->
            <div class="max-w-lg">
                <div class="rounded-xl border border-zinc-300 dark:border-zinc-700 bg-white dark:bg-zinc-900 p-6 shadow-lg">
                    <form action="/admin/movies/${schedule.movie.movieId}/schedules/save" method="post" class="space-y-6">
                        <input type="hidden" name="scheduleId" value="${schedule.scheduleId}" />
                        <input type="hidden" name="movie.movieId" value="${schedule.movie.movieId}" />

                        <!-- Show Date -->
                        <div>
                            <label class="block text-sm font-semibold mb-2">Show Date</label>
                            <input type="date" name="showDate" value="${schedule.showDate}" min="${schedule.movie.releaseDate}" class="w-full rounded-lg border px-4 py-3"/>
                        </div>

                        <!-- Show Time -->
                        <div>
                            <label class="block text-sm font-semibold mb-2">Show Time</label>
                            <input type="time" name="showTime" value="${schedule.showTime}" class="w-full rounded-lg border px-4 py-3"/>
                        </div>

                        <!-- Theater -->
                        <div>
                            <label class="block text-sm font-semibold mb-2">Theater</label>
                            <input type="text" name="theater" value="${schedule.theater}" class="w-full rounded-lg border px-4 py-3"/>
                        </div>

                        <!-- Experience -->
                        <div>
                            <label class="block text-sm font-semibold mb-2">Experience Type</label>
                            <input type="text" name="experience" value="${schedule.experience}" class="w-full rounded-lg border px-4 py-3"/>
                        </div>

                        <!-- Seat Layout -->
                        <div>
                            <label class="block text-sm font-semibold mb-2">Seat Layout</label>
                            <select name="layout.layoutId" class="w-full rounded-lg border px-4 py-3">
                                <option value="">-- Select Seat Layout --</option>
                                <c:forEach var="layout" items="${seatLayouts}">
                                    <option value="${layout.layoutId}"
                                            <c:if test="${schedule.layout != null && schedule.layout.layoutId == layout.layoutId}">selected</c:if>>
                                            ${layout.layoutName}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>


                        <!-- Actions -->
                        <div class="flex items-center justify-end gap-4 pt-6 border-t">
                            <a href="/admin/movies/${schedule.movie.movieId}/schedules" class="flex items-center gap-2 rounded-lg border px-6 py-3 text-sm font-semibold">Cancel</a>
                            <button type="submit" class="flex items-center gap-2 rounded-lg bg-blood-red px-6 py-3 text-sm font-semibold text-white hover:bg-red-800">
                                <span class="material-symbols-outlined text-base">save</span>
                                <c:choose>
                                    <c:when test="${schedule.scheduleId != 0}">Update Schedule</c:when>
                                    <c:otherwise>Save Schedule</c:otherwise>
                                </c:choose>
                            </button>
                        </div>

                    </form>
                </div>
            </div>
        </main>
    </div>
</div>
</body>
</html>

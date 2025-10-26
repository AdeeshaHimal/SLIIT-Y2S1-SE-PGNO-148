<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <link rel="preconnect" href="https://fonts.gstatic.com/" crossorigin/>
    <link href="https://fonts.googleapis.com/css2?display=swap&family=Plus+Jakarta+Sans:wght@400;500;600;700;800" rel="stylesheet"/>
    <title>Movie House Admin - Movie Form</title>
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
            <h2 class="text-2xl font-bold text-white">
                <c:choose>
                    <c:when test="${movie.movieId != 0}">Edit Movie</c:when>
                    <c:otherwise>Add Movie</c:otherwise>
                </c:choose>
            </h2>
            <div class="flex items-center gap-4">
                <div class="flex flex-col items-end">
                    <span class="text-sm font-semibold text-zinc-200">${loggedInUser.name}</span>
                    <span class="text-xs text-zinc-400">${loggedInUser.role}</span>
                </div>
            </div>
        </header>

        <!-- Content -->
        <main class="flex-1 p-6">
            <div class="flex items-center justify-between mb-6">
                <h3 class="text-xl font-bold text-zinc-900 dark:text-white">
                    <c:choose>
                        <c:when test="${movie.movieId != 0}">Edit Movie Details</c:when>
                        <c:otherwise>Add New Movie</c:otherwise>
                    </c:choose>
                </h3>
                <a href="/admin/movies" class="flex items-center gap-2 rounded-lg border border-zinc-300 dark:border-zinc-600 bg-white dark:bg-zinc-700 px-4 py-2.5 text-sm font-semibold text-zinc-700 dark:text-zinc-300 hover:bg-zinc-50 dark:hover:bg-zinc-600 transition-colors">
                    <span class="material-symbols-outlined text-base">arrow_back</span>Back to Movies
                </a>
            </div>

            <!-- Movie Form Card -->
            <div class="max-w-3xl">
                <div class="rounded-xl border border-zinc-300 dark:border-zinc-700 bg-white dark:bg-zinc-900 p-6 shadow-lg">
                    <form action="/admin/movies/save" method="post" class="space-y-6">
                        <input type="hidden" name="movieId" value="${movie.movieId}" />
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                            <div>
                                <label class="block text-sm font-semibold mb-2">Title</label>
                                <input type="text" name="title" value="${movie.title}" class="w-full rounded-lg border px-4 py-3" />
                            </div>
                            <div>
                                <label class="block text-sm font-semibold mb-2">Genre</label>
                                <input type="text" name="genre" value="${movie.genre}" class="w-full rounded-lg border px-4 py-3" />
                            </div>
                        </div>
                        <div>
                            <label class="block text-sm font-semibold mb-2">Description</label>
                            <textarea name="description" rows="4" class="w-full rounded-lg border px-4 py-3">${movie.description}</textarea>
                        </div>
                        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
                            <div>
                                <label class="block text-sm font-semibold mb-2">Duration (minutes)</label>
                                <input type="number" name="durationMinutes" value="${movie.durationMinutes}" class="w-full rounded-lg border px-4 py-3" />
                            </div>
                            <div>
                                <label class="block text-sm font-semibold mb-2">Language</label>
                                <input type="text" name="language" value="${movie.language}" class="w-full rounded-lg border px-4 py-3" />
                            </div>
                            <div>
                                <label class="block text-sm font-semibold mb-2">Rating</label>
                                <input type="number" step="0.1" name="rating" value="${movie.rating}" class="w-full rounded-lg border px-4 py-3" />
                            </div>
                        </div>
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                            <div>
                                <label class="block text-sm font-semibold mb-2">Release Date</label>
                                <input type="date" name="releaseDate" value="${movie.releaseDate}" class="w-full rounded-lg border px-4 py-3" />
                            </div>
                            <div>
                                <label class="block text-sm font-semibold mb-2">Poster Path</label>
                                <input type="text" name="posterPath" value="${movie.posterPath}" placeholder="/images/movie-poster.jpg" class="w-full rounded-lg border px-4 py-3" required/>
                            </div>
                        </div>
                        <div class="flex items-center justify-end gap-4 pt-6 border-t">
                            <a href="/admin/movies" class="flex items-center gap-2 rounded-lg border px-6 py-3 text-sm font-semibold">Cancel</a>
                            <button type="submit" class="bg-green-600 hover:bg-green-700 text-white font-medium px-4 py-2 rounded-md">
                                <span class="material-symbols-outlined text-base">save</span>
                                <c:choose>
                                    <c:when test="${movie.movieId != 0}">Update Movie</c:when>
                                    <c:otherwise>Save Movie</c:otherwise>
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

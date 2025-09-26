<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Netflix-style Movie App</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
        tailwind.config = {
            theme: {
                extend: {
                    colors: {
                        'netflix-red': '#E50914',
                        'netflix-black': '#141414',
                        'netflix-dark-gray': '#2D2D2D'
                    }
                }
            }
        }
    </script>
</head>
<body class="bg-netflix-black text-white min-h-screen">
<!-- Navigation -->
<nav class="bg-netflix-black px-6 py-4 fixed w-full z-50">
    <div class="container mx-auto flex justify-between items-center">
        <h1 class="text-netflix-red text-3xl font-bold">MOVIE<span class="text-white">FLIX</span></h1>
        <div class="flex space-x-6">
            <a href="/my-bookings" class="hover:text-gray-300 transition">My Bookings</a>
            <a href="/my-payments" class="hover:text-gray-300 transition">My Payments</a>
            <a href="/foods-beverages" class="hover:text-gray-300 transition">Foods & Beverages</a>
            <a href="/food-orders" class="hover:text-gray-300 transition">Food Orders</a>
        </div>
    </div>
</nav>

<!-- Main Content -->
<main class="pt-20 pb-10">
    <!-- Hero Section -->
    <section class="relative h-96 bg-gradient-to-r from-netflix-black via-netflix-dark-gray to-netflix-black">
        <div class="absolute inset-0 bg-opacity-50 bg-netflix-black"></div>
        <div class="relative container mx-auto px-6 h-full flex items-center">
            <div class="max-w-2xl">
                <h2 class="text-5xl font-bold mb-4">Featured Movie</h2>
                <p class="text-xl mb-6">Watch the latest blockbuster hits and classic favorites</p>
                <button class="bg-netflix-red hover:bg-red-700 text-white px-8 py-3 rounded-lg font-semibold transition">
                    Watch Now
                </button>
            </div>
        </div>
    </section>

    <!-- Movie List Section -->
    <section class="container mx-auto px-6 py-10">
        <h3 class="text-3xl font-bold mb-6 border-l-4 border-netflix-red pl-4">Popular Movies</h3>

        <!-- Search and Filter -->
        <div class="mb-8 flex flex-col sm:flex-row gap-4">
            <input type="text" id="searchInput" placeholder="Search movies..."
                   class="flex-1 bg-netflix-dark-gray border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
            <select id="filterSelect" class="bg-netflix-dark-gray border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                <option value="all">All Movies</option>
                <option value="action">Action</option>
                <option value="drama">Drama</option>
                <option value="comedy">Comedy</option>
            </select>
        </div>

        <!-- Movies Grid -->
        <div id="moviesGrid" class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 xl:grid-cols-5 gap-6">
            <!-- Movies will be dynamically loaded here -->
        </div>
    </section>
</main>

<!-- Movie Modal -->
<div id="movieModal" class="fixed inset-0 bg-black bg-opacity-90 hidden z-50 flex items-center justify-center p-4">
    <div class="bg-netflix-dark-gray rounded-lg max-w-2xl w-full max-h-90vh overflow-y-auto">
        <div class="p-6">
            <div class="flex justify-between items-start mb-4">
                <h3 id="modalTitle" class="text-2xl font-bold"></h3>
                <button id="closeModal" class="text-gray-400 hover:text-white text-2xl">&times;</button>
            </div>
            <div id="modalContent" class="space-y-4">
                <!-- Movie details will be loaded here -->
            </div>
        </div>
    </div>
</div>

<script src="/js/movies.js"></script>
<script src="/js/index.js"></script>
</body>
</html>
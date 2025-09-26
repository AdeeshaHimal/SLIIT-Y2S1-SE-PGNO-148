<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Bookings - Netflix Style</title>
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
            <a href="/" class="hover:text-gray-300 transition">Home</a>
            <a href="/booking.html" class="hover:text-gray-300 transition">Book Movie</a>
            <a href="#" class="text-netflix-red font-semibold">My Bookings</a>
            <a href="#" class="hover:text-gray-300 transition">Profile</a>
        </div>
    </div>
</nav>

<!-- Main Content -->
<main class="pt-20 pb-10">
    <div class="container mx-auto px-6">
        <!-- Page Header -->
        <div class="text-center mb-8">
            <h2 class="text-4xl font-bold mb-4">My Bookings</h2>
            <p class="text-xl text-gray-300">Manage your movie bookings</p>
        </div>

        <!-- Stats Overview -->
        <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
            <div class="bg-netflix-dark-gray rounded-lg p-6 text-center">
                <div class="text-3xl font-bold text-netflix-red mb-2" id="totalBookings">0</div>
                <div class="text-gray-300">Total Bookings</div>
            </div>
            <div class="bg-netflix-dark-gray rounded-lg p-6 text-center">
                <div class="text-3xl font-bold text-green-400 mb-2" id="activeBookings">0</div>
                <div class="text-gray-300">Active Bookings</div>
            </div>
            <div class="bg-netflix-dark-gray rounded-lg p-6 text-center">
                <div class="text-3xl font-bold text-blue-400 mb-2" id="totalSpent">LKR 0</div>
                <div class="text-gray-300">Total Spent</div>
            </div>
        </div>

        <!-- Filters and Search -->
        <div class="bg-netflix-dark-gray rounded-lg p-6 mb-6">
            <div class="flex flex-col md:flex-row gap-4 justify-between items-center">
                <h3 class="text-2xl font-bold border-l-4 border-netflix-red pl-4">Your Bookings</h3>
                <div class="flex flex-col sm:flex-row gap-4">
                    <input type="text" id="searchBookings" placeholder="Search bookings..."
                           class="bg-black border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red w-full sm:w-64">
                    <select id="filterStatus" class="bg-black border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                        <option value="all">All Status</option>
                        <option value="active">Active</option>
                        <option value="upcoming">Upcoming</option>
                        <option value="past">Past</option>
                    </select>
                </div>
            </div>
        </div>

        <!-- Bookings List -->
        <div id="bookingsContainer">
            <!-- Bookings will be loaded here -->
        </div>

        <!-- Empty State -->
        <div id="emptyState" class="hidden text-center py-16">
            <div class="text-6xl mb-4">🎬</div>
            <h3 class="text-2xl font-bold mb-2">No Bookings Found</h3>
            <p class="text-gray-300 mb-6">You haven't made any bookings yet.</p>
            <a href="/booking.html" class="bg-netflix-red hover:bg-red-700 px-6 py-3 rounded-lg font-semibold transition inline-block">
                Book Your First Movie
            </a>
        </div>

        <!-- Loading Spinner -->
        <div id="loadingSpinner" class="text-center py-8">
            <div class="inline-block animate-spin rounded-full h-12 w-12 border-b-2 border-netflix-red"></div>
            <p class="mt-4">Loading your bookings...</p>
        </div>
    </div>
</main>

<!-- Delete Confirmation Modal -->
<div id="deleteModal" class="fixed inset-0 bg-black bg-opacity-90 hidden z-50 flex items-center justify-center p-4">
    <div class="bg-netflix-dark-gray rounded-lg max-w-md w-full">
        <div class="p-6">
            <div class="flex justify-between items-start mb-4">
                <h3 class="text-xl font-bold text-red-400">Confirm Deletion</h3>
                <button id="closeDeleteModal" class="text-gray-400 hover:text-white text-2xl">&times;</button>
            </div>
            <div class="text-gray-300 mb-6">
                <p>Are you sure you want to delete this booking?</p>
                <p class="text-sm mt-2 text-red-400">This action cannot be undone.</p>
            </div>
            <div class="flex space-x-4">
                <button id="cancelDelete"
                        class="flex-1 bg-gray-600 hover:bg-gray-700 px-4 py-2 rounded-lg font-semibold transition">
                    Cancel
                </button>
                <button id="confirmDelete"
                        class="flex-1 bg-netflix-red hover:bg-red-700 px-4 py-2 rounded-lg font-semibold transition">
                    Delete Booking
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Success Message -->
<div id="successMessage" class="fixed top-4 right-4 bg-green-600 text-white px-6 py-3 rounded-lg shadow-lg hidden z-50">
    <div class="flex items-center">
        <span class="text-lg mr-2">✓</span>
        <span id="successText">Booking deleted successfully!</span>
    </div>
</div>

<script src="/js/booking_management/my_bookings.js"></script>
</body>
</html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%
    // Redirect to login page if user is not logged in
    if (session.getAttribute("loggedInUser") == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Home - Movie House</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined" rel="stylesheet">
    <style>
        .material-symbols-outlined {
            font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
        }
    </style>
</head>
<body class="bg-gradient-to-br from-gray-50 to-gray-100 font-['Plus_Jakarta_Sans'] min-h-screen">

<!-- Top User Bar -->
<div class="bg-gray-900 text-white py-2 relative z-50">
    <div class="container mx-auto px-6">
        <div class="flex justify-between items-center">
            <!-- Welcome Message -->
            <div class="text-sm text-gray-300">
                <span class="material-symbols-outlined align-middle text-base mr-1">waving_hand</span>
                Welcome, ${loggedInUser.name} - Enjoy the Magic of Cinema
            </div>

            <!-- User Actions -->
            <div class="flex items-center space-x-4">
                <!-- User Profile Dropdown -->
                <div class="relative group">
                    <div class="flex items-center space-x-2 cursor-pointer py-1">
                        <div class="w-8 h-8 bg-gradient-to-br from-red-500 to-red-700 rounded-full flex items-center justify-center">
                            <span class="material-symbols-outlined text-white text-sm">person</span>
                        </div>
                        <span class="text-sm font-medium">${loggedInUser.name}</span>
                        <span class="material-symbols-outlined text-sm text-gray-400 group-hover:text-white transition-colors">expand_more</span>
                    </div>

                    <!-- Dropdown Menu -->
                    <div class="absolute right-0 mt-2 w-48 bg-gray-800 rounded-lg shadow-xl py-2 opacity-0 invisible group-hover:opacity-100 group-hover:visible transition-all duration-300 z-50 border border-gray-700">
                        <a href="${pageContext.request.contextPath}/customer/profile" class="flex items-center px-4 py-2 text-sm text-gray-300 hover:bg-gray-700 hover:text-white transition-colors">
                            <span class="material-symbols-outlined mr-3 text-base">account_circle</span>
                            My Profile
                        </a>
                        <a href="${pageContext.request.contextPath}/customer/bookings" class="flex items-center px-4 py-2 text-sm text-gray-300 hover:bg-gray-700 hover:text-white transition-colors">
                            <span class="material-symbols-outlined mr-3 text-base">confirmation_number</span>
                            My Bookings
                        </a>
                        <div class="border-t border-gray-700 my-1"></div>
                        <a href="${pageContext.request.contextPath}/logout" class="flex items-center px-4 py-2 text-sm text-gray-300 hover:bg-gray-700 hover:text-white transition-colors">
                            <span class="material-symbols-outlined mr-3 text-base">logout</span>
                            Sign Out
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Navigation Header (Home tab only) -->
<header class="bg-white shadow-lg sticky top-0 z-40">
    <div class="container mx-auto px-6">
        <div class="flex items-center justify-between py-4">
            <div class="flex items-center space-x-3">
                <div class="flex items-center justify-center w-12 h-12 bg-red-600 rounded-xl">
                    <svg class="w-8 h-8 text-white" fill="currentColor" viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg">
                        <path d="M36.7 44c-2.7 0-5.1-4.2-6.3-10.3C29.1 39.8 26.7 44 24 44s-5.1-4.2-6.4-10.3C16.4 39.8 14 44 11.3 44 7.3 44 4 35 4 24S7.3 4 11.3 4c2.7 0 5.1 4.2 6.4 10.3C18.9 8.2 21.3 4 24 4c2.7 0 5.1 4.2 6.4 10.3C31.6 8.2 34 4 36.7 4 40.7 4 44 13 44 24s-3.3 20-7.3 20Z"></path>
                    </svg>
                </div>
                <div>
                    <h1 class="text-2xl font-bold bg-gradient-to-r from-red-600 to-red-800 bg-clip-text text-transparent">MovieHouse</h1>
                    <p class="text-xs text-gray-500">Premium Cinema Experience</p>
                </div>
            </div>

            <!-- Navigation Menu -->
            <a href="${pageContext.request.contextPath}/customer" class="flex items-center space-x-2 text-red-600 font-semibold border-b-2 border-red-600 pb-2 px-2">
                <span class="material-symbols-outlined text-lg">home</span>
                <span>Home</span>
            </a>
        </div>

        <!-- Mobile Navigation -->
        <nav class="md:hidden border-t border-gray-200 py-3">
            <div class="flex items-center justify-between space-x-4 overflow-x-auto">
                <a href="/customer" class="flex items-center space-x-2 text-gray-600 hover:text-red-600 font-medium transition-colors duration-200 whitespace-nowrap">
                    <span class="material-symbols-outlined text-lg">home</span>
                    <span class="text-sm">Home</span>
                </a>
            </div>
        </nav>
    </div>
</header>

<!-- Hero Section -->
<section class="bg-gradient-to-r from-red-700 to-red-900 text-white py-16">
    <div class="container mx-auto px-6 text-center">
        <h1 class="text-4xl md:text-5xl font-bold mb-4">Now Showing</h1>
        <p class="text-xl opacity-90 max-w-2xl mx-auto">Discover the latest blockbusters and timeless classics in our premium theaters</p>
        <div class="mt-6 flex justify-center space-x-4">
            <div class="bg-white/20 backdrop-blur-sm rounded-full px-4 py-2 text-sm">
                <span class="material-symbols-outlined align-middle text-base mr-1">star</span>
                Premium Experience
            </div>
            <div class="bg-white/20 backdrop-blur-sm rounded-full px-4 py-2 text-sm">
                <span class="material-symbols-outlined align-middle text-base mr-1">volunteer_activism</span>
                Comfort Seating
            </div>
            <div class="bg-white/20 backdrop-blur-sm rounded-full px-4 py-2 text-sm">
                <span class="material-symbols-outlined align-middle text-base mr-1">headphones</span>
                Dolby Atmos
            </div>
        </div>
    </div>
</section>

<!-- Search Bar -->
<section class="bg-white py-6 border-b">
    <div class="container mx-auto px-6">
        <div class="max-w-2xl mx-auto">
            <div class="relative">
                <span class="material-symbols-outlined absolute left-4 top-1/2 transform -translate-y-1/2 text-gray-400">search</span>
                <input type="text"
                       id="searchInput"
                       placeholder="Search for movies..."
                       class="w-full pl-12 pr-4 py-3 rounded-lg border border-gray-300 bg-gray-50 text-gray-800 placeholder-gray-500 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent">
                <div class="absolute right-3 top-1/2 transform -translate-y-1/2">
                    <span class="material-symbols-outlined text-gray-400">search</span>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Movies Grid -->
<main class="container mx-auto px-6 py-12">
    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-8" id="moviesGrid">
        <c:forEach var="movie" items="${movies}">
            <div class="group bg-white rounded-2xl shadow-lg hover:shadow-2xl transition-all duration-500 overflow-hidden transform hover:-translate-y-2 movie-card">
                <div class="relative overflow-hidden">
                    <img src="${movie.posterPath}" alt="${movie.title} Poster"
                         class="w-full h-80 object-cover group-hover:scale-110 transition-transform duration-500">
                    <div class="absolute inset-0 bg-black bg-opacity-0 group-hover:bg-opacity-30 transition-all duration-300 flex items-center justify-center">
                        <a href="/customer/movies/${movie.movieId}"
                           class="bg-red-600 text-white px-6 py-3 rounded-full font-semibold transform translate-y-10 opacity-0 group-hover:translate-y-0 group-hover:opacity-100 transition-all duration-300 hover:bg-red-700 flex items-center space-x-2">
                            <span class="material-symbols-outlined text-lg">visibility</span>
                            <span>View Details</span>
                        </a>
                    </div>
                </div>
                <div class="p-6">
                    <h3 class="text-xl font-bold text-gray-800 mb-4 text-center movie-title">${movie.title}</h3>
                    <div class="flex justify-between items-center">
                        <a href="/customer/movies/${movie.movieId}"
                           class="text-red-600 hover:text-red-700 font-semibold flex items-center space-x-2 transition-colors duration-200">
                            <span class="material-symbols-outlined text-xl">confirmation_number</span>
                            <span>Book Tickets</span>
                        </a>
                        <button class="text-gray-400 hover:text-red-500 transition-colors duration-200 favorite-btn">
                            <span class="material-symbols-outlined text-2xl">favorite</span>
                        </button>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>

    <c:if test="${empty movies}">
        <div class="text-center py-16">
            <span class="material-symbols-outlined text-6xl text-gray-300 mb-4">movie</span>
            <h3 class="text-2xl font-semibold text-gray-600 mb-2">No Movies Available</h3>
            <p class="text-gray-500">Check back later for new releases!</p>
        </div>
    </c:if>

    <div id="noResults" class="text-center py-16 hidden">
        <span class="material-symbols-outlined text-6xl text-gray-300 mb-4">search_off</span>
        <h3 class="text-2xl font-semibold text-gray-600 mb-2">No Movies Found</h3>
        <p class="text-gray-500">Try searching with different keywords</p>
    </div>
</main>

<!-- Footer -->
<footer class="bg-gray-900 text-white py-12 mt-16">
    ...
</footer>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const searchInput = document.getElementById('searchInput');
        const moviesGrid = document.getElementById('moviesGrid');
        const noResults = document.getElementById('noResults');
        const movieCards = document.querySelectorAll('.movie-card');

        searchInput.addEventListener('input', function(e) {
            const searchTerm = e.target.value.toLowerCase().trim();
            let hasVisibleCards = false;

            movieCards.forEach(card => {
                const title = card.querySelector('.movie-title').textContent.toLowerCase();
                if (title.includes(searchTerm)) {
                    card.style.display = 'block';
                    hasVisibleCards = true;
                } else {
                    card.style.display = 'none';
                }
            });

            if (hasVisibleCards || searchTerm === '') {
                noResults.classList.add('hidden');
                moviesGrid.classList.remove('hidden');
            } else {
                noResults.classList.remove('hidden');
                moviesGrid.classList.add('hidden');
            }
        });

        document.querySelectorAll('.favorite-btn').forEach(btn => {
            btn.addEventListener('click', function() {
                const icon = this.querySelector('.material-symbols-outlined');
                if (icon.style.fontVariationSettings === "'FILL' 1") {
                    icon.style.fontVariationSettings = "'FILL' 0";
                    this.classList.remove('text-red-500');
                    this.classList.add('text-gray-400');
                } else {
                    icon.style.fontVariationSettings = "'FILL' 1";
                    this.classList.remove('text-gray-400');
                    this.classList.add('text-red-500');
                }
            });
        });
    });
</script>

</body>
</html>

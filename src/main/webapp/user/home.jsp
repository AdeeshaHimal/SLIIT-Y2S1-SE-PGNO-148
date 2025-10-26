<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <link rel="preconnect" href="https://fonts.gstatic.com/" crossorigin/>
    <link href="https://fonts.googleapis.com/css2?display=swap&family=Plus+Jakarta+Sans:wght@400;500;600;700;800" rel="stylesheet"/>
    <title>Movie House - Premium Cinema Experience</title>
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
<!-- Navigation Header -->
<header class="bg-white shadow-lg sticky top-0 z-40">
    <div class="container mx-auto px-6">
        <div class="flex items-center justify-between py-4">
            <!-- Logo and Brand -->
            <div class="flex items-center space-x-3">
                <div class="flex items-center justify-center w-12 h-12 rounded-xl overflow-hidden">
                    <img src="${pageContext.request.contextPath}/images/Logo%203.png"
                         alt="Logo"
                         class="w-12 h-12 object-cover">
                </div>
                <div>
                    <h1 class="text-2xl font-bold bg-gradient-to-r from-red-600 to-red-800 bg-clip-text text-transparent">
                        Movie House
                    </h1>
                    <p class="text-xs text-gray-500">Premium Cinema Experience</p>
                </div>
            </div>


            <!-- Navigation Menu -->
            <nav class="hidden md:flex items-center space-x-8">
                <a href="/" class="flex items-center space-x-2 text-red-600 font-semibold border-b-2 border-red-600 pb-2 px-2">
                    <span class="material-symbols-outlined text-lg">home</span>
                    <span>Home</span>
                </a>
                <a href="/customer/movies" class="flex items-center space-x-2 text-gray-600 hover:text-red-600 font-medium transition-colors duration-200">
                    <span class="material-symbols-outlined text-lg">movie</span>
                    <span>Movies</span>
                </a>
                <a href="#" class="flex items-center space-x-2 text-gray-600 hover:text-red-600 font-medium transition-colors duration-200">
                    <span class="material-symbols-outlined text-lg">reviews</span>
                    <span>Reviews</span>
                </a>
                <a href="#" class="flex items-center space-x-2 text-gray-600 hover:text-red-600 font-medium transition-colors duration-200">
                    <span class="material-symbols-outlined text-lg">contact_support</span>
                    <span>Contact Us</span>
                </a>
            </nav>

            <!-- User Actions -->
            <div class="flex items-center space-x-4">
                <a href="/login" class="text-sm text-gray-600 hover:text-red-600 transition-colors duration-200 flex items-center space-x-1">
                    <span class="material-symbols-outlined text-base">login</span>
                    <span>Login</span>
                </a>
                <a href="/register" class="bg-red-600 text-white px-4 py-2 rounded-lg text-sm font-medium hover:bg-red-700 transition-colors duration-200 flex items-center space-x-1">
                    <span class="material-symbols-outlined text-base">person_add</span>
                    <span>Register</span>
                </a>
            </div>
        </div>
    </div>
</header>

<!-- Hero Section -->
<section class="bg-gradient-to-r from-red-700 to-red-900 text-white py-20">
    <div class="container mx-auto px-6 text-center">
        <h1 class="text-5xl md:text-6xl font-bold mb-6">Welcome to Movie House</h1>
        <p class="text-xl opacity-90 max-w-3xl mx-auto mb-8">Experience the magic of cinema with our premium theaters, comfortable seating, and state-of-the-art sound systems.</p>
        <div class="flex justify-center space-x-4 mb-8">
            <a href="/customer/movies" class="bg-white text-red-600 px-8 py-3 rounded-lg font-semibold hover:bg-gray-100 transition-colors duration-200 flex items-center space-x-2">
                <span class="material-symbols-outlined text-lg">movie</span>
                <span>Browse Movies</span>
            </a>
            <a href="/register" class="bg-red-600 text-white px-8 py-3 rounded-lg font-semibold hover:bg-red-700 transition-colors duration-200 flex items-center space-x-2">
                <span class="material-symbols-outlined text-lg">person_add</span>
                <span>Get Started</span>
            </a>
        </div>
        <div class="flex justify-center space-x-6">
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

<!-- Features Section -->
<section class="py-16 bg-white">
    <div class="container mx-auto px-6">
        <h2 class="text-3xl font-bold text-center text-gray-800 mb-12">Why Choose Movie House?</h2>
        <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
            <div class="text-center">
                <div class="w-16 h-16 bg-red-100 rounded-full flex items-center justify-center mx-auto mb-4">
                    <span class="material-symbols-outlined text-red-600 text-2xl">movie</span>
                </div>
                <h3 class="text-xl font-semibold text-gray-800 mb-2">Latest Movies</h3>
                <p class="text-gray-600">Watch the newest blockbusters and timeless classics in our premium theaters.</p>
            </div>
            <div class="text-center">
                <div class="w-16 h-16 bg-red-100 rounded-full flex items-center justify-center mx-auto mb-4">
                    <span class="material-symbols-outlined text-red-600 text-2xl">event_seat</span>
                </div>
                <h3 class="text-xl font-semibold text-gray-800 mb-2">Comfortable Seating</h3>
                <p class="text-gray-600">Relax in our plush, reclining seats designed for maximum comfort.</p>
            </div>
            <div class="text-center">
                <div class="w-16 h-16 bg-red-100 rounded-full flex items-center justify-center mx-auto mb-4">
                    <span class="material-symbols-outlined text-red-600 text-2xl">restaurant</span>
                </div>
                <h3 class="text-xl font-semibold text-gray-800 mb-2">Food & Drinks</h3>
                <p class="text-gray-600">Enjoy delicious snacks and beverages delivered to your seat.</p>
            </div>
        </div>
    </div>
</section>

<!-- CTA Section -->
<section class="bg-gray-900 text-white py-16">
    <div class="container mx-auto px-6 text-center">
        <h2 class="text-3xl font-bold mb-4">Ready to Experience Cinema?</h2>
        <p class="text-xl opacity-90 mb-8 max-w-2xl mx-auto">Join thousands of movie lovers who trust Movie House for their entertainment needs.</p>
        <div class="flex justify-center space-x-4">
            <a href="/register" class="bg-red-600 text-white px-8 py-3 rounded-lg font-semibold hover:bg-red-700 transition-colors duration-200">
                Create Account
            </a>
            <a href="/customer/movies" class="bg-transparent border-2 border-white text-white px-8 py-3 rounded-lg font-semibold hover:bg-white hover:text-gray-900 transition-colors duration-200">
                Browse Movies
            </a>
        </div>
    </div>
</section>

<!-- Footer -->
<footer class="bg-gray-900 text-white py-12">
    <div class="container mx-auto px-6">
        <div class="grid grid-cols-1 md:grid-cols-4 gap-8">
            <div>
                <div class="flex items-center space-x-3">
                    <div class="flex items-center justify-center w-12 h-12 rounded-xl overflow-hidden">
                        <img src="${pageContext.request.contextPath}/images/Logo%203.png"
                             alt="Logo"
                             class="w-12 h-12 object-cover">
                    </div>
                    <h3 class="text-xl font-bold">Movie House</h3>
                </div>
                <p class="text-gray-400 text-sm">Premium cinema experience with the latest technology and comfortable seating.</p>
            </div>

            <div>
                <h4 class="text-lg font-semibold mb-4">Quick Links</h4>
                <ul class="space-y-2">
                    <li><a href="/customer/movies" class="text-gray-400 hover:text-white transition-colors">Movies</a></li>
                    <li><a href="#" class="text-gray-400 hover:text-white transition-colors">Reviews</a></li>
                    <li><a href="#" class="text-gray-400 hover:text-white transition-colors">Contact</a></li>
                </ul>
            </div>
            <div>
                <h4 class="text-lg font-semibold mb-4">Support</h4>
                <ul class="space-y-2">
                    <li><a href="#" class="text-gray-400 hover:text-white transition-colors">Help Center</a></li>
                    <li><a href="#" class="text-gray-400 hover:text-white transition-colors">Terms of Service</a></li>
                    <li><a href="#" class="text-gray-400 hover:text-white transition-colors">Privacy Policy</a></li>
                    <li><a href="#" class="text-gray-400 hover:text-white transition-colors">FAQ</a></li>
                </ul>
            </div>
            <div>
                <h4 class="text-lg font-semibold mb-4">Contact Info</h4>
                <div class="space-y-2 text-gray-400 text-sm">
                    <p>Movie House Cinema,</p>
                    <p>New Kandy Road,</p>
                    <p>Malabe.</p>
                    <p>Phone: (071) 997 4791</p>
                    <p>Email: info@moviehouse.com</p>
                </div>
            </div>
        </div>
        <div class="border-t border-gray-800 mt-8 pt-8 text-center text-gray-400 text-sm">
            <p>&copy; 2025 Movie House. All rights reserved.</p>
        </div>
    </div>
</footer>
</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${movie.title} - MovieHouse</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined" rel="stylesheet">
    <style>
        .material-symbols-outlined {
            font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
        }
        .schedule-option {
            transition: all 0.3s ease;
        }
        .schedule-option.selected {
            background: linear-gradient(135deg, #fef2f2, #fee2e2);
            border-color: #fecaca;
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(254, 202, 202, 0.3);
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
                Welcome to MovieHouse - Experience the Magic of Cinema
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

<!-- Navigation Header -->
<header class="bg-white shadow-lg sticky top-0 z-40">
    <div class="container mx-auto px-6 flex items-center justify-between py-4">
        <!-- Logo and Brand -->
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

        <!-- Navigation Menu & Back Button -->
        <div class="flex items-center space-x-6">
            <nav class="hidden md:flex items-center space-x-8">
                <a href="/customer" class="flex items-center space-x-2 text-gray-600 hover:text-red-600 font-medium transition-colors duration-200">
                    <span class="material-symbols-outlined text-lg">home</span>
                    <span>Home</span>
                </a>
                <a href="/customer/movies" class="flex items-center space-x-2 text-red-600 font-semibold border-b-2 border-red-600 pb-2 px-2">
                    <span class="material-symbols-outlined text-lg">movie</span>
                    <span>Movies</span>
                </a>
                <a href="/customer/reviews" class="flex items-center space-x-2 text-gray-600 hover:text-red-600 font-medium transition-colors duration-200">
                    <span class="material-symbols-outlined text-lg">reviews</span>
                    <span>Reviews</span>
                </a>
            </nav>

            <!-- Back to Home Button -->
            <a href="/customer/movies" class="flex items-center space-x-2 bg-red-600 text-white px-6 py-2 rounded-lg font-semibold hover:bg-red-700 transition-colors duration-200">
                <span class="material-symbols-outlined text-lg">arrow_back</span>
                <span>Back to Home</span>
            </a>
        </div>
    </div>
</header>



<!-- Success Message -->
<c:if test="${not empty param.success}">
    <div class="container mx-auto px-6 mt-6">
        <div class="bg-green-100 border border-green-400 text-green-800 px-6 py-4 rounded-lg flex items-center space-x-3">
            <span class="material-symbols-outlined text-green-600 text-xl">check_circle</span>
            <div>
                <h4 class="font-semibold">Booking Successful!</h4>
                <p class="text-sm">Your tickets have been booked successfully. Check your email for confirmation.</p>
            </div>
        </div>
    </div>
</c:if>

<!-- Movie Details & Booking Form -->
<main class="container mx-auto px-6 py-8">
    <div class="bg-white rounded-2xl shadow-xl overflow-hidden mb-8">
        <div class="flex flex-col lg:flex-row">
            <!-- Poster Section -->
            <div class="lg:w-1/3 p-8 bg-gradient-to-br from-gray-50 to-gray-100 flex flex-col items-center">
                <img src="${movie.posterPath}" alt="Movie Poster"
                     class="w-full max-w-sm rounded-2xl shadow-2xl transform hover:scale-105 transition-transform duration-500 mb-6">

                <div class="w-full max-w-sm space-y-4 bg-white rounded-xl p-6 shadow-lg">
                    <div class="flex justify-between items-center text-sm border-b pb-2">
                        <span class="text-gray-600">Duration</span>
                        <span class="font-semibold text-gray-800">${movie.durationMinutes} mins</span>
                    </div>
                    <div class="flex justify-between items-center text-sm border-b pb-2">
                        <span class="text-gray-600">Rating</span>
                        <span class="font-semibold text-gray-800 flex items-center space-x-1">
                            <span class="material-symbols-outlined text-yellow-500 text-base">star</span>
                            <span>${movie.rating}</span>
                        </span>
                    </div>
                    <div class="flex justify-between items-center text-sm border-b pb-2">
                        <span class="text-gray-600">Genre</span>
                        <span class="font-semibold text-gray-800">${movie.genre}</span>
                    </div>
                    <div class="flex justify-between items-center text-sm border-b pb-2">
                        <span class="text-gray-600">Language</span>
                        <span class="font-semibold text-gray-800">${movie.language}</span>
                    </div>
                    <div class="flex justify-between items-center text-sm">
                        <span class="text-gray-600">Release Date</span>
                        <span class="font-semibold text-gray-800">${movie.releaseDate}</span>
                    </div>
                </div>
            </div>

            <!-- Info Section & Schedules -->
            <div class="lg:w-2/3 p-8">
                <h2 class="text-4xl font-bold text-gray-900 mb-4">${movie.title}</h2>
                <p class="text-gray-700 text-lg leading-relaxed mb-8">${movie.description}</p>

                <div class="mt-8">
                    <div class="flex items-center space-x-3 mb-6">
                        <span class="material-symbols-outlined text-red-600 text-2xl">confirmation_number</span>
                        <h3 class="text-2xl font-bold text-gray-900">Available Showtimes</h3>
                    </div>

                    <form action="${pageContext.request.contextPath}/customer/booking/create" method="get" id="bookingForm" class="space-y-6">
                        <input type="hidden" name="customerId" value="${customerId}" />
                        <input type="hidden" name="movieId" value="${movie.movieId}" />
                        <input type="hidden" name="scheduleId" id="scheduleIdInput" required />

                        <c:forEach var="entry" items="${schedulesByDate}">
                            <div class="border border-gray-200 rounded-xl p-6 hover:shadow-lg transition-shadow duration-300">
                                <h4 class="text-lg font-bold text-gray-800 mb-4 flex items-center space-x-2">
                                    <span class="material-symbols-outlined text-red-600">calendar_month</span>
                                    <span>${entry.key}</span>
                                </h4>

                                <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-3">
                                    <c:forEach var="schedule" items="${entry.value}">
                                        <label class="schedule-option bg-white border-2 border-gray-200 rounded-lg p-3 cursor-pointer hover:border-red-200 transition-all duration-300 flex flex-col items-center text-center"
                                               data-schedule-id="${schedule.scheduleId}">
                                            <input type="radio" name="scheduleSelect" value="${schedule.scheduleId}" required class="hidden"/>

                                            <div class="text-lg font-bold text-gray-800 mb-1">${schedule.showTime}</div>
                                            <div class="bg-red-50 text-red-700 px-2 py-1 rounded-full text-xs font-semibold mb-1">${schedule.experience}</div>
                                            <div class="flex items-center space-x-1 text-gray-600 text-xs">
                                                <span class="material-symbols-outlined text-xs">location_on</span>
                                                <span>${schedule.theater}</span>
                                            </div>
                                            <div class="mt-2 w-4 h-4 rounded-full border-2 border-gray-300 transition-colors duration-300 schedule-indicator"></div>
                                        </label>
                                    </c:forEach>
                                </div>
                            </div>
                        </c:forEach>

                        <div class="text-left pt-4">
                            <button type="submit" id="bookButton"
                                    class="bg-red-600 text-white px-8 py-3 rounded-lg font-semibold shadow-md hover:bg-red-700 transform hover:scale-105 transition-all duration-300 disabled:opacity-50 disabled:cursor-not-allowed disabled:transform-none flex items-center space-x-2">
                                <span class="material-symbols-outlined">confirmation_number</span>
                                <span>Book Selected Showtime</span>
                            </button>
                        </div>
                    </form>

                </div>
            </div>
        </div>
    </div>
</main>

<!-- Footer -->
<footer class="bg-gray-900 text-white py-12 mt-16">
    <!-- Footer content unchanged (can be copied as-is) -->
</footer>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const scheduleOptions = document.querySelectorAll('.schedule-option');
        const scheduleIdInput = document.getElementById('scheduleIdInput');
        const bookButton = document.getElementById('bookButton');

        scheduleOptions.forEach(option => {
            option.addEventListener('click', function() {
                scheduleOptions.forEach(opt => {
                    opt.classList.remove('selected');
                    opt.style.borderColor = '#e5e7eb';
                    const indicator = opt.querySelector('.schedule-indicator');
                    indicator.style.borderColor = '#d1d5db';
                    indicator.style.backgroundColor = 'transparent';
                    const radio = opt.querySelector('input[type="radio"]');
                    radio.checked = false;
                });

                this.classList.add('selected');
                this.style.borderColor = '#fecaca';
                const indicator = this.querySelector('.schedule-indicator');
                indicator.style.borderColor = '#ea2a33';
                indicator.style.backgroundColor = '#ea2a33';
                const radio = this.querySelector('input[type="radio"]');
                radio.checked = true;
                scheduleIdInput.value = this.getAttribute('data-schedule-id');
                bookButton.disabled = false;
            });
        });

        const bookingForm = document.getElementById('bookingForm');
        bookingForm.addEventListener('submit', function(e) {
            if (!scheduleIdInput.value) {
                e.preventDefault();
                alert('Please select a showtime before booking.');
                return false;
            }
        });

        bookButton.disabled = true;
    });
</script>

</body>
</html>

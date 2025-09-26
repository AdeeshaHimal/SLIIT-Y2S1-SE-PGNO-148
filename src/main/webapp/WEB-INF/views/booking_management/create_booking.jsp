<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Movie - Netflix Style</title>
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
            <a href="#" class="hover:text-gray-300 transition">My Bookings</a>
            <a href="#" class="hover:text-gray-300 transition">Profile</a>
        </div>
    </div>
</nav>

<!-- Main Content -->
<main class="pt-20 pb-10">
    <div class="container mx-auto px-6">
        <!-- Booking Header -->
        <div class="text-center mb-8">
            <h2 class="text-4xl font-bold mb-4">Book Your Movie</h2>
            <p class="text-xl text-gray-300">Secure your seats for an unforgettable experience</p>
        </div>

        <div class="max-w-4xl mx-auto">
            <!-- Movie Selection Section -->
            <div class="bg-netflix-dark-gray rounded-lg p-6 mb-6">
                <h3 class="text-2xl font-bold mb-4 border-l-4 border-netflix-red pl-4">Select Movie</h3>
                <div id="moviesGrid" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
                    <!-- Movies will be loaded here -->
                </div>
            </div>

            <!-- Booking Form Section -->
            <div id="bookingForm" class="bg-netflix-dark-gray rounded-lg p-6 hidden">
                <h3 class="text-2xl font-bold mb-6 border-l-4 border-netflix-red pl-4">Booking Details</h3>

                <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
                    <!-- Selected Movie Info -->
                    <div class="space-y-4">
                        <h4 class="text-lg font-semibold">Selected Movie</h4>
                        <div id="selectedMovieInfo" class="bg-black p-4 rounded-lg">
                            <!-- Movie info will be populated here -->
                        </div>
                    </div>

                    <!-- Booking Form -->
                    <div class="space-y-4">
                        <h4 class="text-lg font-semibold">Booking Information</h4>

                        <div>
                            <label class="block text-sm font-medium mb-2">Number of Seats</label>
                            <input type="number" id="numOfSeats" min="1" max="10" value="1"
                                   class="w-full bg-black border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                        </div>

                        <div>
                            <label class="block text-sm font-medium mb-2">Booking Date & Time</label>
                            <input type="datetime-local" id="bookingDate"
                                   class="w-full bg-black border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                        </div>

                        <!-- Price Calculation -->
                        <div class="bg-black p-4 rounded-lg">
                            <div class="flex justify-between mb-2">
                                <span>Seat Price:</span>
                                <span id="seatPrice">LKR 1,000.00</span>
                            </div>
                            <div class="flex justify-between mb-2">
                                <span>Number of Seats:</span>
                                <span id="seatsCount">1</span>
                            </div>
                            <div class="flex justify-between font-bold text-lg border-t border-gray-600 pt-2">
                                <span>Total Amount:</span>
                                <span id="totalAmount">LKR 1,000.00</span>
                            </div>
                        </div>

                        <!-- Action Buttons -->
                        <div class="flex space-x-4 pt-4">
                            <button id="backToSelection"
                                    class="bg-gray-600 hover:bg-gray-700 px-6 py-3 rounded-lg font-semibold transition flex-1">
                                Back to Selection
                            </button>
                            <button id="confirmBooking"
                                    class="bg-netflix-red hover:bg-red-700 px-6 py-3 rounded-lg font-semibold transition flex-1">
                                Confirm Booking
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Loading Spinner -->
            <div id="loadingSpinner" class="hidden text-center py-8">
                <div class="inline-block animate-spin rounded-full h-12 w-12 border-b-2 border-netflix-red"></div>
                <p class="mt-4">Processing your booking...</p>
            </div>

            <!-- Success Message -->
            <div id="successMessage" class="hidden text-center py-8">
                <div class="text-green-400 text-6xl mb-4">✓</div>
                <h3 class="text-2xl font-bold mb-2">Booking Successful!</h3>
                <p class="text-gray-300 mb-6">Your movie booking has been confirmed.</p>
                <button id="proceedToPayment"
                        class="bg-netflix-red hover:bg-red-700 px-8 py-3 rounded-lg font-semibold transition">
                    Proceed to Payment
                </button>
            </div>
        </div>
    </div>
</main>

<!-- Error Modal -->
<div id="errorModal" class="fixed inset-0 bg-black bg-opacity-90 hidden z-50 flex items-center justify-center p-4">
    <div class="bg-netflix-dark-gray rounded-lg max-w-md w-full">
        <div class="p-6">
            <div class="flex justify-between items-start mb-4">
                <h3 class="text-xl font-bold text-red-400">Booking Error</h3>
                <button id="closeErrorModal" class="text-gray-400 hover:text-white text-2xl">&times;</button>
            </div>
            <div id="errorMessage" class="text-gray-300 mb-6">
                <!-- Error message will be shown here -->
            </div>
            <button id="retryBooking"
                    class="w-full bg-netflix-red hover:bg-red-700 px-6 py-3 rounded-lg font-semibold transition">
                Try Again
            </button>
        </div>
    </div>
</div>

<script src="/js/booking_management/create_booking.js"></script>
</body>
</html>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Payments - Netflix Style</title>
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
            <a href="/my-bookings" class="hover:text-gray-300 transition">My Bookings</a>
            <a href="/my-payments" class="text-netflix-red font-semibold">My Payments</a>
        </div>
    </div>
</nav>

<!-- Main Content -->
<main class="pt-20 pb-10">
    <div class="container mx-auto px-6">
        <!-- Page Header -->
        <div class="text-center mb-8">
            <h2 class="text-4xl font-bold mb-4">My Payments</h2>
            <p class="text-xl text-gray-300">View your payment history and transaction details</p>
        </div>

        <!-- Stats Overview -->
        <div class="grid grid-cols-1 md:grid-cols-4 gap-6 mb-8">
            <div class="bg-netflix-dark-gray rounded-lg p-6 text-center">
                <div class="text-3xl font-bold text-netflix-red mb-2" id="totalPayments">0</div>
                <div class="text-gray-300">Total Payments</div>
            </div>
            <div class="bg-netflix-dark-gray rounded-lg p-6 text-center">
                <div class="text-3xl font-bold text-green-400 mb-2" id="completedPayments">0</div>
                <div class="text-gray-300">Completed</div>
            </div>
            <div class="bg-netflix-dark-gray rounded-lg p-6 text-center">
                <div class="text-3xl font-bold text-yellow-400 mb-2" id="pendingPayments">0</div>
                <div class="text-gray-300">Pending</div>
            </div>
            <div class="bg-netflix-dark-gray rounded-lg p-6 text-center">
                <div class="text-3xl font-bold text-blue-400 mb-2" id="totalAmount">LKR 0</div>
                <div class="text-gray-300">Total Amount</div>
            </div>
        </div>

        <!-- Filters and Search -->
        <div class="bg-netflix-dark-gray rounded-lg p-6 mb-6">
            <div class="flex flex-col md:flex-row gap-4 justify-between items-center">
                <h3 class="text-2xl font-bold border-l-4 border-netflix-red pl-4">Payment History</h3>
                <div class="flex flex-col sm:flex-row gap-4">
                    <input type="text" id="searchPayments" placeholder="Search payments..."
                           class="bg-black border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red w-full sm:w-64">
                    <select id="filterStatus" class="bg-black border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                        <option value="all">All Status</option>
                        <option value="COMPLETED">Completed</option>
                        <option value="PENDING">Pending</option>
                        <option value="FAILED">Failed</option>
                        <option value="REFUNDED">Refunded</option>
                    </select>
                    <select id="filterMethod" class="bg-black border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                        <option value="all">All Methods</option>
                        <option value="CARD">Card</option>
                        <option value="BANK_TRANSFER">Bank Transfer</option>
                        <option value="CASH">Cash</option>
                        <option value="OTHER">Other</option>
                    </select>
                </div>
            </div>
        </div>

        <!-- Payments List -->
        <div id="paymentsContainer">
            <!-- Payments will be loaded here -->
        </div>

        <!-- Empty State -->
        <div id="emptyState" class="hidden text-center py-16">
            <div class="text-6xl mb-4">💳</div>
            <h3 class="text-2xl font-bold mb-2">No Payments Found</h3>
            <p class="text-gray-300 mb-6">You haven't made any payments yet.</p>
            <a href="/booking.html" class="bg-netflix-red hover:bg-red-700 px-6 py-3 rounded-lg font-semibold transition inline-block">
                Make Your First Booking
            </a>
        </div>

        <!-- Loading Spinner -->
        <div id="loadingSpinner" class="text-center py-8">
            <div class="inline-block animate-spin rounded-full h-12 w-12 border-b-2 border-netflix-red"></div>
            <p class="mt-4">Loading your payments...</p>
        </div>
    </div>
</main>

<!-- Payment Details Modal -->
<div id="paymentModal" class="fixed inset-0 bg-black bg-opacity-90 hidden z-50 flex items-center justify-center p-4">
    <div class="bg-netflix-dark-gray rounded-lg max-w-2xl w-full max-h-90vh overflow-y-auto">
        <div class="p-6">
            <div class="flex justify-between items-start mb-6">
                <h3 class="text-2xl font-bold">Payment Details</h3>
                <button id="closePaymentModal" class="text-gray-400 hover:text-white text-2xl">&times;</button>
            </div>
            <div id="paymentDetails" class="space-y-4">
                <!-- Payment details will be loaded here -->
            </div>
        </div>
    </div>
</div>

<!-- Success Message -->
<div id="successMessage" class="fixed top-4 right-4 bg-green-600 text-white px-6 py-3 rounded-lg shadow-lg hidden z-50">
    <div class="flex items-center">
        <span class="text-lg mr-2">✓</span>
        <span id="successText">Payment information loaded successfully!</span>
    </div>
</div>

<script src="/js/payment_management/my_payments.js"></script>
</body>
</html>
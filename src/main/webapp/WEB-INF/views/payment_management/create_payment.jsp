<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payment - Netflix Style</title>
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
            <a href="#" class="hover:text-gray-300 transition">Payment History</a>
        </div>
    </div>
</nav>

<!-- Main Content -->
<main class="pt-20 pb-10">
    <div class="container mx-auto px-6">
        <!-- Payment Header -->
        <div class="text-center mb-8">
            <h2 class="text-4xl font-bold mb-4">Complete Your Payment</h2>
            <p class="text-xl text-gray-300">Secure payment for your booking</p>
        </div>

        <div class="max-w-2xl mx-auto">
            <!-- Payment Summary -->
            <div class="bg-netflix-dark-gray rounded-lg p-6 mb-6">
                <h3 class="text-2xl font-bold mb-4 border-l-4 border-netflix-red pl-4">Payment Summary</h3>

                <div id="paymentSummary" class="space-y-4">
                    <!-- Payment details will be loaded here -->
                </div>
            </div>

            <!-- Payment Form -->
            <div class="bg-netflix-dark-gray rounded-lg p-6">
                <h3 class="text-2xl font-bold mb-6 border-l-4 border-netflix-red pl-4">Payment Details</h3>

                <form id="paymentForm" class="space-y-6">
                    <!-- Payment Method -->
                    <div>
                        <label class="block text-sm font-medium mb-3">Payment Method</label>
                        <div class="grid grid-cols-2 gap-4">
                            <label class="flex items-center p-4 border border-gray-600 rounded-lg cursor-pointer hover:border-netflix-red transition">
                                <input type="radio" name="paymentMethod" value="CARD" class="mr-3" checked>
                                <span>Credit/Debit Card</span>
                            </label>
                            <label class="flex items-center p-4 border border-gray-600 rounded-lg cursor-pointer hover:border-netflix-red transition">
                                <input type="radio" name="paymentMethod" value="BANK_TRANSFER" class="mr-3">
                                <span>Bank Transfer</span>
                            </label>
                            <label class="flex items-center p-4 border border-gray-600 rounded-lg cursor-pointer hover:border-netflix-red transition">
                                <input type="radio" name="paymentMethod" value="CASH" class="mr-3">
                                <span>Cash</span>
                            </label>
                            <label class="flex items-center p-4 border border-gray-600 rounded-lg cursor-pointer hover:border-netflix-red transition">
                                <input type="radio" name="paymentMethod" value="OTHER" class="mr-3">
                                <span>Other</span>
                            </label>
                        </div>
                    </div>

                    <!-- Card Details (shown only when card is selected) -->
                    <div id="cardDetails" class="space-y-4">
                        <div class="grid grid-cols-2 gap-4">
                            <div>
                                <label class="block text-sm font-medium mb-2">Card Number</label>
                                <input type="text" id="cardNumber" placeholder="1234 5678 9012 3456"
                                       class="w-full bg-black border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                            </div>
                            <div>
                                <label class="block text-sm font-medium mb-2">Expiry Date</label>
                                <input type="text" id="expiryDate" placeholder="MM/YY"
                                       class="w-full bg-black border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                            </div>
                        </div>
                        <div class="grid grid-cols-2 gap-4">
                            <div>
                                <label class="block text-sm font-medium mb-2">CVV</label>
                                <input type="text" id="cvv" placeholder="123"
                                       class="w-full bg-black border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                            </div>
                            <div>
                                <label class="block text-sm font-medium mb-2">Card Holder Name</label>
                                <input type="text" id="cardHolder" placeholder="John Doe"
                                       class="w-full bg-black border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                            </div>
                        </div>
                    </div>

                    <!-- Bank Transfer Details (shown only when bank transfer is selected) -->
                    <div id="bankTransferDetails" class="space-y-4 hidden">
                        <div>
                            <label class="block text-sm font-medium mb-2">Bank Name</label>
                            <input disabled value="BOC BANK - KADAWATHA" type="text" id="bankName" placeholder="Enter bank name"
                                   class="w-full bg-black border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                        </div>
                        <div>
                            <label class="block text-sm font-medium mb-2">Account Number</label>
                            <input disabled value="84941124-JKL KUMAR"  type="text" id="accountNumber" placeholder="Enter account number"
                                   class="w-full bg-black border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                        </div>
                    </div>

                    <!-- Additional Note -->
                    <div>
                        <label class="block text-sm font-medium mb-2">Additional Note (Optional)</label>
                        <textarea id="additionalNote" rows="3" placeholder="Any additional information..."
                                  class="w-full bg-black border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red"></textarea>
                    </div>

                    <!-- Terms and Conditions -->
                    <div class="flex items-center">
                        <input type="checkbox" id="termsAgreement" class="mr-3">
                        <label for="termsAgreement" class="text-sm">
                            I agree to the <a href="#" class="text-netflix-red hover:underline">Terms and Conditions</a>
                        </label>
                    </div>

                    <!-- Action Buttons -->
                    <div class="flex space-x-4 pt-4">
                        <button type="button" id="cancelPayment"
                                class="bg-gray-600 hover:bg-gray-700 px-6 py-3 rounded-lg font-semibold transition flex-1">
                            Cancel
                        </button>
                        <button type="submit" id="processPayment"
                                class="bg-netflix-red hover:bg-red-700 px-6 py-3 rounded-lg font-semibold transition flex-1">
                            Process Payment
                        </button>
                    </div>
                </form>
            </div>

            <!-- Loading Spinner -->
            <div id="loadingSpinner" class="hidden text-center py-8">
                <div class="inline-block animate-spin rounded-full h-12 w-12 border-b-2 border-netflix-red"></div>
                <p class="mt-4">Processing your payment...</p>
            </div>

            <!-- Success Message -->
            <div id="successMessage" class="hidden text-center py-8">
                <div class="text-green-400 text-6xl mb-4">✓</div>
                <h3 class="text-2xl font-bold mb-2">Payment Successful!</h3>
                <p class="text-gray-300 mb-6">Your payment has been processed successfully.</p>
                <div class="flex space-x-4">
                    <button id="viewBooking"
                            class="bg-gray-600 hover:bg-gray-700 px-6 py-3 rounded-lg font-semibold transition flex-1">
                        View Booking
                    </button>
                    <button id="goHome"
                            class="bg-netflix-red hover:bg-red-700 px-6 py-3 rounded-lg font-semibold transition flex-1">
                        Go to Home
                    </button>
                </div>
            </div>
        </div>
    </div>
</main>

<!-- Error Modal -->
<div id="errorModal" class="fixed inset-0 bg-black bg-opacity-90 hidden z-50 flex items-center justify-center p-4">
    <div class="bg-netflix-dark-gray rounded-lg max-w-md w-full">
        <div class="p-6">
            <div class="flex justify-between items-start mb-4">
                <h3 class="text-xl font-bold text-red-400">Payment Error</h3>
                <button id="closeErrorModal" class="text-gray-400 hover:text-white text-2xl">&times;</button>
            </div>
            <div id="errorMessage" class="text-gray-300 mb-6">
                <!-- Error message will be shown here -->
            </div>
            <button id="retryPayment"
                    class="w-full bg-netflix-red hover:bg-red-700 px-6 py-3 rounded-lg font-semibold transition">
                Try Again
            </button>
        </div>
    </div>
</div>

<script src="/js/payment_management/create_payment.js"></script>
</body>
</html>
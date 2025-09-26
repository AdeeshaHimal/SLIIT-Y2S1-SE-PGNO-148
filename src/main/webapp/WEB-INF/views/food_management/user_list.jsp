<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Foods & Beverages - MOVIEFLIX</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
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
                <a href="/my-payments" class="hover:text-gray-300 transition">My Payments</a>
                <a href="/foods-beverages" class="hover:text-gray-300 transition font-bold text-netflix-red">Foods & Beverages</a>
                <a href="/food-orders" class="hover:text-gray-300 transition">Food Orders</a>
            </div>
            <div class="relative">
                <button id="cartButton" class="text-white hover:text-netflix-red transition">
                    <i class="fas fa-shopping-cart text-xl"></i>
                    <span id="cartCount" class="absolute -top-2 -right-2 bg-netflix-red text-white text-xs rounded-full h-5 w-5 flex items-center justify-center">0</span>
                </button>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <main class="pt-20 pb-10">
        <!-- Hero Section -->
        <section class="relative h-64 bg-gradient-to-r from-netflix-black via-netflix-dark-gray to-netflix-black">
            <div class="absolute inset-0 bg-opacity-50 bg-netflix-black"></div>
            <div class="relative container mx-auto px-6 h-full flex items-center">
                <div class="max-w-2xl">
                    <h2 class="text-4xl font-bold mb-4">Foods & Beverages</h2>
                    <p class="text-xl mb-6">Enhance your movie experience with our delicious snacks and drinks</p>
                </div>
            </div>
        </section>

        <!-- Food List Section -->
        <section class="container mx-auto px-6 py-10">
            <!-- Search and Filter -->
            <div class="mb-8 flex flex-col sm:flex-row gap-4">
                <input type="text" id="searchInput" placeholder="Search foods..."
                       class="flex-1 bg-netflix-dark-gray border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                <select id="priceFilter" class="bg-netflix-dark-gray border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                    <option value="all">All Prices</option>
                    <option value="low">Under $5</option>
                    <option value="medium">$5 - $10</option>
                    <option value="high">Over $10</option>
                </select>
            </div>

            <!-- Foods Grid -->
            <div id="foodsGrid" class="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-6">
                <!-- Foods will be dynamically loaded here -->
                <div id="loadingState" class="col-span-full flex justify-center py-12">
                    <i class="fas fa-spinner fa-spin text-netflix-red text-4xl"></i>
                </div>
            </div>
        </section>
    </main>

    <!-- Cart Sidebar -->
    <div id="cartSidebar" class="fixed top-0 right-0 h-full w-80 bg-netflix-dark-gray transform translate-x-full transition-transform duration-300 ease-in-out z-50 overflow-y-auto">
        <div class="p-6">
            <div class="flex justify-between items-center mb-6">
                <h3 class="text-xl font-bold">Your Cart</h3>
                <button id="closeCart" class="text-gray-400 hover:text-white">
                    <i class="fas fa-times"></i>
                </button>
            </div>
            
            <div id="cartItems" class="space-y-4">
                <!-- Cart items will be loaded here -->
            </div>
            
            <div id="emptyCart" class="py-8 text-center">
                <i class="fas fa-shopping-cart text-gray-500 text-4xl mb-4"></i>
                <p class="text-gray-400">Your cart is empty</p>
            </div>
            
            <div id="cartTotal" class="mt-6 pt-4 border-t border-gray-700 hidden">
                <div class="flex justify-between text-lg font-semibold">
                    <span>Total:</span>
                    <span id="totalAmount">$0.00</span>
                </div>
                <button id="checkoutBtn" class="w-full mt-4 bg-netflix-red hover:bg-red-700 text-white py-2 rounded-lg transition">
                    Checkout
                </button>
            </div>
        </div>
    </div>

    <!-- Food Detail Modal -->
    <div id="foodModal" class="fixed inset-0 bg-black bg-opacity-90 hidden z-50 flex items-center justify-center p-4">
        <div class="bg-netflix-dark-gray rounded-lg max-w-md w-full">
            <div class="p-6">
                <div class="flex justify-between items-start mb-4">
                    <h3 id="modalTitle" class="text-2xl font-bold"></h3>
                    <button id="closeModal" class="text-gray-400 hover:text-white text-2xl">&times;</button>
                </div>
                <div id="modalContent" class="space-y-4">
                    <!-- Food details will be loaded here -->
                </div>
                <div class="mt-6 flex items-center justify-between">
                    <div class="flex items-center">
                        <button id="decreaseQuantity" class="bg-gray-700 hover:bg-gray-600 text-white w-8 h-8 rounded-l-lg flex items-center justify-center">
                            <i class="fas fa-minus"></i>
                        </button>
                        <input type="number" id="quantityInput" value="1" min="1" max="10" class="bg-gray-800 border-0 text-center w-12 h-8 text-white" readonly>
                        <button id="increaseQuantity" class="bg-gray-700 hover:bg-gray-600 text-white w-8 h-8 rounded-r-lg flex items-center justify-center">
                            <i class="fas fa-plus"></i>
                        </button>
                    </div>
                    <button id="addToCartBtn" class="bg-netflix-red hover:bg-red-700 text-white px-4 py-2 rounded-lg transition">
                        Add to Cart
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- Checkout Modal -->
    <div id="checkoutModal" class="fixed inset-0 bg-black bg-opacity-90 hidden z-50 flex items-center justify-center p-4">
        <div class="bg-netflix-dark-gray rounded-lg max-w-md w-full">
            <div class="p-6">
                <div class="flex justify-between items-start mb-4">
                    <h3 class="text-2xl font-bold">Checkout</h3>
                    <button id="closeCheckoutModal" class="text-gray-400 hover:text-white text-2xl">&times;</button>
                </div>
                <form id="orderForm" class="space-y-4">
                    <div>
                        <label for="address" class="block text-sm font-medium mb-1">Delivery Address</label>
                        <input type="text" id="address" class="w-full bg-gray-800 border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                        <p id="addressError" class="text-red-500 text-xs mt-1 hidden">Please enter a valid address (min 10 characters)</p>
                    </div>
                    <div>
                        <label for="contactName" class="block text-sm font-medium mb-1">Contact Name</label>
                        <input type="text" id="contactName" class="w-full bg-gray-800 border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                        <p id="contactNameError" class="text-red-500 text-xs mt-1 hidden">Please enter a valid name (letters only)</p>
                    </div>
                    <div>
                        <label for="contactNumber" class="block text-sm font-medium mb-1">Contact Number</label>
                        <input type="text" id="contactNumber" class="w-full bg-gray-800 border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                        <p id="contactNumberError" class="text-red-500 text-xs mt-1 hidden">Please enter a valid phone number (10-15 digits)</p>
                    </div>
                    <div>
                        <label for="deliveryMethod" class="block text-sm font-medium mb-1">Delivery Method</label>
                        <select id="deliveryMethod" class="w-full bg-gray-800 border border-gray-600 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                            <option value="standard">Standard Delivery</option>
                            <option value="express">Express Delivery</option>
                            <option value="pickup">Pickup at Theater</option>
                        </select>
                    </div>
                    <div class="pt-4 border-t border-gray-700">
                        <div class="flex justify-between text-lg font-semibold">
                            <span>Total Amount:</span>
                            <span id="modalTotalAmount">$0.00</span>
                        </div>
                    </div>
                    <p id="orderError" class="text-red-500 text-sm mt-1 hidden">There was an error processing your order. Please try again.</p>
                    <button type="submit" id="placeOrderBtn" class="w-full bg-netflix-red hover:bg-red-700 text-white py-2 rounded-lg transition">
                        Place Order
                    </button>
                </form>
            </div>
        </div>
    </div>

    <!-- Loading Overlay -->
    <div id="loadingOverlay" class="fixed inset-0 bg-black bg-opacity-80 hidden z-[60] flex items-center justify-center">
        <div class="text-center">
            <i class="fas fa-spinner fa-spin text-netflix-red text-5xl mb-4"></i>
            <p class="text-white text-xl">Processing your order...</p>
        </div>
    </div>

    <!-- Toast Notification -->
    <div id="toast" class="fixed bottom-4 right-4 px-4 py-2 rounded-lg shadow-lg transform transition-transform duration-300 translate-y-20 z-50">
        <div class="flex items-center">
            <i id="toastIcon" class="mr-2"></i>
            <span id="toastMessage"></span>
        </div>
    </div>

    <script src="/js/food_management/user_list.js"></script>
</body>
</html>
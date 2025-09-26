<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders - MOVIEFLIX</title>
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
                <a href="/foods" class="hover:text-gray-300 transition">Foods</a>
                <a href="/my-orders" class="hover:text-gray-300 transition font-bold text-netflix-red">My Orders</a>
                <a href="/my-account" class="hover:text-gray-300 transition">My Account</a>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <main class="pt-20 pb-10">
        <!-- Header Section -->
        <section class="container mx-auto px-6 py-4">
            <div class="flex justify-between items-center">
                <h2 class="text-2xl font-bold">My Orders</h2>
            </div>
        </section>

        <!-- Orders List -->
        <section class="container mx-auto px-6 py-4 mt-4">
            <div class="bg-netflix-dark-gray rounded-lg overflow-hidden">
                <div class="overflow-x-auto">
                    <table class="min-w-full divide-y divide-gray-700">
                        <thead class="bg-gray-800">
                            <tr>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-300 uppercase tracking-wider">Order ID</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-300 uppercase tracking-wider">Date</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-300 uppercase tracking-wider">Total</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-300 uppercase tracking-wider">Status</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-300 uppercase tracking-wider">Actions</th>
                            </tr>
                        </thead>
                        <tbody id="ordersTableBody" class="divide-y divide-gray-700">
                            <!-- Orders will be loaded here -->
                            <tr id="loadingRow">
                                <td colspan="5" class="px-6 py-12 text-center">
                                    <i class="fas fa-spinner fa-spin text-netflix-red text-4xl"></i>
                                    <p class="mt-2 text-gray-400">Loading your orders...</p>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                <!-- Empty state -->
                <div id="emptyState" class="hidden py-12 text-center">
                    <i class="fas fa-shopping-bag text-netflix-red text-4xl mb-4"></i>
                    <p class="text-gray-400 text-lg">You don't have any orders yet.</p>
                    <a href="/foods" class="mt-4 inline-block bg-netflix-red hover:bg-red-700 text-white px-6 py-2 rounded-lg transition">
                        Order Food Now
                    </a>
                </div>
            </div>
        </section>
    </main>

    <!-- Order Details Modal -->
    <div id="orderDetailsModal" class="fixed inset-0 bg-black bg-opacity-90 hidden z-50 flex items-center justify-center p-4">
        <div class="bg-netflix-dark-gray rounded-lg max-w-2xl w-full">
            <div class="p-6">
                <div class="flex justify-between items-start mb-4">
                    <h3 class="text-2xl font-bold">Order Details</h3>
                    <button id="closeDetailsModal" class="text-gray-400 hover:text-white text-2xl">&times;</button>
                </div>
                <div class="space-y-4">
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                        <div>
                            <p class="text-gray-400 text-sm">Order ID</p>
                            <p id="detailsOrderId" class="font-medium"></p>
                        </div>
                        <div>
                            <p class="text-gray-400 text-sm">Date</p>
                            <p id="detailsDate" class="font-medium"></p>
                        </div>
                        <div>
                            <p class="text-gray-400 text-sm">Status</p>
                            <p id="detailsStatus" class="font-medium"></p>
                        </div>
                        <div>
                            <p class="text-gray-400 text-sm">Total</p>
                            <p id="detailsTotal" class="font-medium"></p>
                        </div>
                    </div>
                    
                    <div>
                        <p class="text-gray-400 text-sm">Delivery Address</p>
                        <p id="detailsAddress" class="font-medium"></p>
                    </div>
                    
                    <div>
                        <p class="text-gray-400 text-sm">Contact Information</p>
                        <p id="detailsContact" class="font-medium"></p>
                    </div>
                    
                    <div>
                        <p class="text-gray-400 text-sm">Delivery Method</p>
                        <p id="detailsDeliveryMethod" class="font-medium"></p>
                    </div>
                    
                    <div>
                        <h4 class="font-medium mb-2">Order Items</h4>
                        <div id="detailsOrderItems" class="space-y-2 max-h-60 overflow-y-auto">
                            <!-- Order items will be loaded here -->
                        </div>
                    </div>
                    
                    <div id="cancelOrderSection" class="pt-4 border-t border-gray-700 hidden">
                        <button id="cancelOrderBtn" class="bg-red-600 hover:bg-red-700 text-white px-4 py-2 rounded-lg transition">
                            Cancel Order
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <div id="deleteModal" class="fixed inset-0 bg-black bg-opacity-90 hidden z-50 flex items-center justify-center p-4">
        <div class="bg-netflix-dark-gray rounded-lg max-w-md w-full">
            <div class="p-6">
                <div class="flex justify-between items-start mb-4">
                    <h3 class="text-2xl font-bold">Confirm Delete</h3>
                    <button id="closeDeleteModal" class="text-gray-400 hover:text-white text-2xl">&times;</button>
                </div>
                <p class="mb-6">Are you sure you want to delete this order? This action cannot be undone.</p>
                <div class="flex justify-end space-x-3">
                    <button id="cancelDeleteBtn" class="bg-gray-700 hover:bg-gray-600 text-white px-4 py-2 rounded-lg transition">
                        Cancel
                    </button>
                    <button id="confirmDeleteBtn" class="bg-red-600 hover:bg-red-700 text-white px-4 py-2 rounded-lg transition">
                        Delete
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- Loading Overlay -->
    <div id="loadingOverlay" class="fixed inset-0 bg-black bg-opacity-80 hidden z-[60] flex items-center justify-center">
        <div class="text-center">
            <i class="fas fa-spinner fa-spin text-netflix-red text-5xl mb-4"></i>
            <p class="text-white text-xl">Processing...</p>
        </div>
    </div>

    <!-- Toast Notification -->
    <div id="toast" class="fixed bottom-4 right-4 px-4 py-2 rounded-lg shadow-lg transform transition-transform duration-300 translate-y-20 z-50">
        <div class="flex items-center">
            <i id="toastIcon" class="mr-2"></i>
            <span id="toastMessage"></span>
        </div>
    </div>

    <script src="/js/order_management/my_orders.js"></script>
</body>
</html>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Management - MOVIEFLIX</title>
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
<body class="bg-white text-gray-800 min-h-screen">
   

    <!-- Main Content -->
    <main class="pt-20 pb-10">
        <!-- Header Section -->
        <section class="container mx-auto px-6 py-4">
            <div class="flex justify-between items-center">
                <h2 class="text-2xl font-bold">Order Management</h2>
            </div>
        </section>

        <!-- Search and Filter -->
        <section class="container mx-auto px-6 py-4 bg-gray-100 rounded-lg">
            <div class="flex flex-col md:flex-row gap-4">
                <div class="flex-1">
                    <input type="text" id="searchInput" placeholder="Search by email, name or order ID..." 
                           class="w-full bg-white border border-gray-300 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                </div>
                <div>
                    <select id="statusFilter" class="bg-white border border-gray-300 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                        <option value="ALL">All Statuses</option>
                        <option value="PENDING">Pending</option>
                        <option value="PROCESSING">Processing</option>
                        <option value="COMPLETED">Completed</option>
                        <option value="CANCELLED">Cancelled</option>
                    </select>
                </div>
            </div>
        </section>

        <!-- Orders Table -->
        <section class="container mx-auto px-6 py-4 mt-4">
            <div class="bg-white border border-gray-200 rounded-lg overflow-hidden shadow">
                <div class="overflow-x-auto">
                    <table class="min-w-full divide-y divide-gray-200">
                        <thead class="bg-gray-50">
                            <tr>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Order ID</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Customer</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Date</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Total</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Status</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
                            </tr>
                        </thead>
                        <tbody id="ordersTableBody" class="divide-y divide-gray-200">
                            <!-- Orders will be loaded here -->
                            <tr id="loadingRow">
                                <td colspan="6" class="px-6 py-12 text-center">
                                    <i class="fas fa-spinner fa-spin text-netflix-red text-4xl"></i>
                                    <p class="mt-2 text-gray-500">Loading orders...</p>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </section>
    </main>

    <!-- Edit Order Modal -->
    <div id="editModal" class="fixed inset-0 bg-gray-800 bg-opacity-75 hidden z-50 flex items-center justify-center p-4">
        <div class="bg-white rounded-lg max-w-2xl w-full shadow-xl">
            <div class="p-6">
                <div class="flex justify-between items-start mb-4">
                    <h3 class="text-2xl font-bold text-gray-800">Edit Order</h3>
                    <button id="closeEditModal" class="text-gray-500 hover:text-gray-700 text-2xl">&times;</button>
                </div>
                <form id="editOrderForm" class="space-y-4">
                    <input type="hidden" id="editOrderId">
                    
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                        <div>
                            <label for="editUserEmail" class="block text-sm font-medium text-gray-700 mb-1">Customer Email</label>
                            <input disabled type="email" id="editUserEmail" class="w-full bg-gray-50 border border-gray-300 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                            <p id="emailError" class="text-red-500 text-xs mt-1 hidden">Please enter a valid email address</p>
                        </div>
                        
                        <div>
                            <label for="editContactName" class="block text-sm font-medium text-gray-700 mb-1">Contact Name</label>
                            <input disabled type="text" id="editContactName" class="w-full bg-gray-50 border border-gray-300 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                            <p id="nameError" class="text-red-500 text-xs mt-1 hidden">Please enter a valid name (letters only)</p>
                        </div>
                        
                        <div>
                            <label for="editContactNumber" class="block text-sm font-medium text-gray-700 mb-1">Contact Number</label>
                            <input disabled type="text" id="editContactNumber" class="w-full bg-gray-50 border border-gray-300 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                            <p id="phoneError" class="text-red-500 text-xs mt-1 hidden">Please enter a valid phone number (10-15 digits)</p>
                        </div>
                        
                        <div>
                            <label for="editDeliveryMethod" class="block text-sm font-medium text-gray-700 mb-1">Delivery Method</label>
                            <select id="editDeliveryMethod" class="w-full bg-gray-50 border border-gray-300 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                                <option value="standard">Standard Delivery</option>
                                <option value="express">Express Delivery</option>
                                <option value="pickup">Pickup at Theater</option>
                            </select>
                        </div>
                        
                        <div>
                            <label for="editOrderStatus" class="block text-sm font-medium text-gray-700 mb-1">Order Status</label>
                            <select id="editOrderStatus" class="w-full bg-gray-50 border border-gray-300 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red">
                               <option value="CANCELLED">Cancelled</option>
<option value="DELIVERED">Delivered</option>
<option value="PENDING">Pending</option>
<option value="OUT_FOR_DELIVERY">Out for Delivery</option>
<option value="CONFIRMED">Confirmed</option>
<option value="PREPARING">Preparing</option>
                            </select>
                        </div>
                        
                        <div>
                            <label for="editTotalBill" class="block text-sm font-medium text-gray-700 mb-1">Total Bill ($)</label>
                            <input type="number" id="editTotalBill" class="w-full bg-gray-50 border border-gray-300 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red" readonly>
                        </div>
                    </div>
                    
                    <div>
                        <label for="editAddress" class="block text-sm font-medium text-gray-700 mb-1">Delivery Address</label>
                        <textarea id="editAddress" rows="3" class="w-full bg-gray-50 border border-gray-300 rounded-lg px-4 py-2 focus:outline-none focus:border-netflix-red"></textarea>
                        <p id="addressError" class="text-red-500 text-xs mt-1 hidden">Please enter a valid address (min 10 characters)</p>
                    </div>
                    
                    <div>
                        <h4 class="font-medium text-gray-700 mb-2">Order Items</h4>
                        <div id="orderItemsList" class="space-y-2 max-h-60 overflow-y-auto">
                            <!-- Order items will be loaded here -->
                        </div>
                    </div>
                    
                    <p id="editOrderError" class="text-red-500 text-sm mt-1 hidden">There was an error updating the order. Please try again.</p>
                    
                    <div class="flex justify-end space-x-3">
                        <button type="button" id="cancelEditBtn" class="bg-gray-200 hover:bg-gray-300 text-gray-800 px-4 py-2 rounded-lg transition">
                            Cancel
                        </button>
                        <button type="submit" id="saveOrderBtn" class="bg-netflix-red hover:bg-red-700 text-white px-4 py-2 rounded-lg transition">
                            Save Changes
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- Delete Confirmation Modal -->
    <div id="deleteModal" class="fixed inset-0 bg-gray-800 bg-opacity-75 hidden z-50 flex items-center justify-center p-4">
        <div class="bg-white rounded-lg max-w-md w-full shadow-xl">
            <div class="p-6">
                <div class="flex justify-between items-start mb-4">
                    <h3 class="text-2xl font-bold text-gray-800">Confirm Delete</h3>
                    <button id="closeDeleteModal" class="text-gray-500 hover:text-gray-700 text-2xl">&times;</button>
                </div>
                <p class="mb-6 text-gray-700">Are you sure you want to delete this order? This action cannot be undone.</p>
                <div class="flex justify-end space-x-3">
                    <button id="cancelDeleteBtn" class="bg-gray-200 hover:bg-gray-300 text-gray-800 px-4 py-2 rounded-lg transition">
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
    <div id="loadingOverlay" class="fixed inset-0 bg-white bg-opacity-80 hidden z-[60] flex items-center justify-center">
        <div class="text-center">
            <i class="fas fa-spinner fa-spin text-netflix-red text-5xl mb-4"></i>
            <p class="text-gray-800 text-xl">Processing...</p>
        </div>
    </div>

    <!-- Toast Notification -->
    <div id="toast" class="fixed bottom-4 right-4 px-4 py-2 rounded-lg shadow-lg transform transition-transform duration-300 translate-y-20 z-50">
        <div class="flex items-center">
            <i id="toastIcon" class="mr-2"></i>
            <span id="toastMessage"></span>
        </div>
    </div>

    <script src="/js/order_management/admin_list.js"></script>
</body>
</html>
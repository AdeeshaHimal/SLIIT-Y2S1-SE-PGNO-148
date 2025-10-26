<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <link rel="preconnect" href="https://fonts.gstatic.com/" crossorigin/>
    <link href="https://fonts.googleapis.com/css2?display=swap&family=Plus+Jakarta+Sans:wght@400;500;600;700;800" rel="stylesheet"/>
    <title>Movie House Admin - Food & Orders Management</title>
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
                        'netflix-red': '#E50914',
                        'netflix-black': '#141414',
                        'netflix-dark-gray': '#2D2D2D'
                    },
                    fontFamily: {
                        display: ["Plus Jakarta Sans"],
                    },
                },
            },
        };
    </script>
    <link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined" rel="stylesheet"/>
</head>

<body class="bg-background-light dark:bg-background-dark font-display text-zinc-900 dark:text-zinc-100">
<div class="flex min-h-screen">

    <!-- Sidebar -->
    <aside class="w-64 flex-shrink-0 bg-white dark:bg-zinc-800 border-r border-zinc-300 dark:border-zinc-700 shadow-lg">
        <div class="flex h-16 items-center justify-center border-b border-zinc-300 dark:border-zinc-700 bg-black">
            <div class="flex items-center gap-3">
                <svg class="h-8 w-8 text-blood-red" fill="none" viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg">
                    <path d="M36.7 44c-2.7 0-5.1-4.2-6.3-10.3C29.1 39.8 26.7 44 24 44s-5.1-4.2-6.4-10.3C16.4 39.8 14 44 11.3 44 7.3 44 4 35 4 24S7.3 4 11.3 4c2.7 0 5.1 4.2 6.4 10.3C18.9 8.2 21.3 4 24 4c2.7 0 5.1 4.2 6.4 10.3C31.6 8.2 34 4 36.7 4 40.7 4 44 13 44 24s-3.3 20-7.3 20Z" fill="currentColor"></path>
                </svg>
                <h1 class="text-xl font-bold text-white">Movie House</h1>
            </div>
        </div>
        <nav class="p-4">
            <ul class="space-y-2">
                <li><a href="/admin" class="flex items-center gap-3 px-4 py-3 text-zinc-700 dark:text-zinc-300 hover:bg-zinc-100 dark:hover:bg-zinc-700 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">dashboard</span>Dashboard</a></li>
                <li><a href="/admin/users" class="flex items-center gap-3 px-4 py-3 text-zinc-700 dark:text-zinc-300 hover:bg-zinc-100 dark:hover:bg-zinc-700 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">group</span>Users</a></li>
                <li><a href="/admin/movies" class="flex items-center gap-3 px-4 py-3 text-zinc-700 dark:text-zinc-300 hover:bg-zinc-100 dark:hover:bg-zinc-700 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">movie</span>Movies</a></li>
                <li><a href="/admin/seats" class="flex items-center gap-3 px-4 py-3 text-zinc-700 dark:text-zinc-300 hover:bg-zinc-100 dark:hover:bg-zinc-700 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">event_seat</span>Seats</a></li>
                <li><a href="/admin/bookings" class="flex items-center gap-3 px-4 py-3 text-zinc-700 dark:text-zinc-300 hover:bg-zinc-100 dark:hover:bg-zinc-700 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">confirmation_number</span>Bookings</a></li>
                <li><a href="/admin/food" class="flex items-center gap-3 px-4 py-3 bg-blood-red text-white rounded-lg font-semibold shadow-md">
                    <span class="material-symbols-outlined text-lg">restaurant</span>Food</a></li>
                <li><a href="/admin/feedback" class="flex items-center gap-3 px-4 py-3 text-zinc-700 dark:text-zinc-300 hover:bg-zinc-100 dark:hover:bg-zinc-700 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">feedback</span>Feedback</a></li>
            </ul>
        </nav>
    </aside>

    <!-- Main Content -->
    <div class="flex flex-1 flex-col">
        <header class="flex h-16 items-center justify-between border-b border-zinc-800 px-6 bg-black shadow-lg">
            <h2 class="text-2xl font-bold text-white">Food & Order Management</h2>
            <div class="flex items-center gap-4">
                <div class="flex flex-col items-end">
                    <span class="text-sm font-semibold text-zinc-200">${loggedInUser.name}</span>
                    <span class="text-xs text-zinc-400">${loggedInUser.role}</span>
                </div>
                <a href="${pageContext.request.contextPath}/logout" class="text-red-400 hover:text-red-500 text-sm">Logout</a>
            </div>
        </header>

        <main class="flex-1 p-6">

            <!-- Alerts -->
            <c:if test="${not empty success}">
                <div class="mb-4 p-3 rounded bg-green-100 text-green-800 font-medium">${success}</div>
            </c:if>
            <c:if test="${not empty error}">
                <div class="mb-4 p-3 rounded bg-red-100 text-red-800 font-medium">${error}</div>
            </c:if>

            <!-- Section Buttons -->
            <div class="flex gap-3 mb-6">
                <button id="foodItemsBtn" class="px-4 py-2 bg-blood-red text-white rounded-md font-semibold">Food Items</button>
                <button id="orderSectionBtn" class="px-4 py-2 bg-zinc-300 text-zinc-800 rounded-md font-semibold hover:bg-zinc-400">Orders</button>
            </div>

            <!-- Food Section -->
            <div id="foodSection">
                <!-- Top Controls -->
                <div class="flex flex-wrap items-center justify-between gap-3 mb-6">
                    <h3 class="text-xl font-bold">Food Items</h3>
                    <div class="flex items-center gap-3">
                        <!-- Search -->
                        <form class="flex items-center" action="${pageContext.request.contextPath}/admin/food/search" method="get">
                            <input type="text" name="query" placeholder="Search food items"
                                   value="${searchQuery != null ? searchQuery : ''}"
                                   class="border border-zinc-300 rounded-l-md px-3 py-2 w-48">
                            <button type="submit" class="bg-blood-red text-white px-4 py-2 rounded-r-md">Search</button>
                        </form>

                        <!-- Add New Button -->
                        <button id="addFoodBtn" class="bg-green-600 hover:bg-green-700 text-white font-medium px-4 py-2 rounded-md flex items-center gap-1">
                            <span class="material-symbols-outlined text-base">add</span> Add New Food Item
                        </button>
                    </div>
                </div>

                <!-- Food Table -->
                <div class="overflow-hidden rounded-xl border border-zinc-300 bg-white shadow-md">
                    <table class="w-full text-sm">
                        <thead class="bg-zinc-100">
                        <tr>
                            <th class="px-4 py-3 text-left font-semibold">ID</th>
                            <th class="px-4 py-3 text-left font-semibold">Name</th>
                            <th class="px-4 py-3 text-left font-semibold">Description</th>
                            <th class="px-4 py-3 text-left font-semibold">Price</th>
                            <th class="px-4 py-3 text-left font-semibold">Image</th>
                            <th class="px-4 py-3 text-left font-semibold">Actions</th>
                        </tr>
                        </thead>
                        <tbody class="divide-y divide-zinc-200">
                        <c:forEach var="food" items="${foods}">
                            <tr class="hover:bg-zinc-50 transition-colors">
                                <td class="px-4 py-3 font-semibold">${food.id}</td>
                                <td class="px-4 py-3 font-bold">${food.name}</td>
                                <td class="px-4 py-3 line-clamp-2">${food.description}</td>
                                <td class="px-4 py-3">LKR ${food.price}</td>
                                <td class="px-4 py-3">
                                    <img src="${food.imageUrl}" alt="Food Image" class="h-12 w-12 rounded object-cover"/>
                                </td>
                                <td class="px-4 py-3 flex flex-col gap-2">
                                    <a href="#" class="text-blue-600 hover:underline flex items-center gap-1 editBtn"
                                       data-id="${food.id}"
                                       data-name="${food.name}"
                                       data-price="${food.price}"
                                       data-description="${food.description}"
                                       data-imageurl="${food.imageUrl}">
                                        <span class="material-symbols-outlined text-sm">edit</span>Edit
                                    </a>
                                    <a href="/admin/food/${food.id}/delete" class="text-red-600 hover:underline flex items-center gap-1"
                                       onclick="return confirm('Are you sure you want to delete this food item?')">
                                        <span class="material-symbols-outlined text-sm">delete</span>Delete
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>

                <!-- Add/Edit Food Modal -->
                <div id="foodModalReusable" class="fixed inset-0 bg-black bg-opacity-50 hidden z-50 flex items-center justify-center p-4">
                    <div class="bg-white dark:bg-zinc-900 rounded-lg max-w-md w-full">
                        <div class="p-6">
                            <div class="flex justify-between items-start mb-4">
                                <h3 id="modalTitleReusable" class="text-xl font-bold">Add New Food</h3>
                                <button id="closeModalReusable" class="text-gray-500 hover:text-gray-700">
                                    <span class="material-symbols-outlined text-base">close</span>
                                </button>
                            </div>

                            <form id="foodFormReusable" method="post" class="space-y-4">
                                <input type="hidden" name="id" id="modalFoodId">
                                <div>
                                    <label for="modalName" class="block text-sm font-medium text-zinc-700 dark:text-zinc-300 mb-1">Name</label>
                                    <input type="text" id="modalName" name="name" required class="w-full border border-zinc-300 dark:border-zinc-600 rounded-lg px-4 py-2 focus:outline-none focus:ring-2 focus:ring-blood-red">
                                </div>
                                <div>
                                    <label for="modalPrice" class="block text-sm font-medium text-zinc-700 dark:text-zinc-300 mb-1">Price (LKR)</label>
                                    <input type="number" id="modalPrice" name="price" step="0.01" min="0" required value="0" class="w-full border border-zinc-300 dark:border-zinc-600 rounded-lg px-4 py-2 focus:outline-none focus:ring-2 focus:ring-blood-red">
                                </div>
                                <div>
                                    <label for="modalDescription" class="block text-sm font-medium text-zinc-700 dark:text-zinc-300 mb-1">Description</label>
                                    <textarea id="modalDescription" name="description" rows="3" class="w-full border border-zinc-300 dark:border-zinc-600 rounded-lg px-4 py-2 focus:outline-none focus:ring-2 focus:ring-blood-red"></textarea>
                                </div>
                                <div>
                                    <label for="modalImageUrl" class="block text-sm font-medium text-zinc-700 dark:text-zinc-300 mb-1">Image URL</label>
                                    <input type="text" id="modalImageUrl" name="imageUrl" class="w-full border border-zinc-300 dark:border-zinc-600 rounded-lg px-4 py-2 focus:outline-none focus:ring-2 focus:ring-blood-red">
                                </div>
                                <div class="flex justify-end space-x-3 pt-4">
                                    <button type="button" id="cancelModalReusable" class="bg-gray-300 hover:bg-gray-400 text-gray-800 px-4 py-2 rounded-lg">Cancel</button>
                                    <button type="submit" id="submitModalReusable" class="px-4 py-2 bg-green-600 text-white rounded-md">Save</button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Order Section -->
            <div id="orderSection" class="hidden">

                <!-- Order Management -->
                <section class="px-6 py-4 bg-gray-100 rounded-lg mb-4">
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

                <div class="overflow-hidden rounded-xl border border-zinc-300 bg-white shadow-md">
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
                                        <input type="email" id="editUserEmail" class="w-full border border-gray-300 rounded-lg px-4 py-2" readonly>
                                    </div>
                                    <div>
                                        <label for="editStatus" class="block text-sm font-medium text-gray-700 mb-1">Status</label>
                                        <select id="editStatus" class="w-full border border-gray-300 rounded-lg px-4 py-2">
                                            <option value="PENDING">Pending</option>
                                            <option value="PROCESSING">Processing</option>
                                            <option value="COMPLETED">Completed</option>
                                            <option value="CANCELLED">Cancelled</option>
                                        </select>
                                    </div>
                                </div>
                                <div class="flex justify-end gap-3 pt-4">
                                    <button type="button" id="cancelEdit" class="bg-gray-300 hover:bg-gray-400 text-gray-800 px-4 py-2 rounded-lg">Cancel</button>
                                    <button type="submit" class="bg-green-600 hover:bg-green-700 text-white px-4 py-2 rounded-lg">Save</button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>

            </div>

        </main>
    </div>
</div>

<style>
    .line-clamp-2 {
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }
</style>

<script>
    // Section Toggle
    const foodSection = document.getElementById('foodSection');
    const orderSection = document.getElementById('orderSection');
    const foodBtn = document.getElementById('foodItemsBtn');
    const orderBtn = document.getElementById('orderSectionBtn');

    foodBtn.addEventListener('click', () => {
        foodSection.classList.remove('hidden');
        orderSection.classList.add('hidden');
        foodBtn.classList.add('bg-blood-red', 'text-white');
        foodBtn.classList.remove('bg-zinc-300', 'text-zinc-800');
        orderBtn.classList.remove('bg-blood-red', 'text-white');
        orderBtn.classList.add('bg-zinc-300', 'text-zinc-800');
    });

    orderBtn.addEventListener('click', () => {
        foodSection.classList.add('hidden');
        orderSection.classList.remove('hidden');
        orderBtn.classList.add('bg-blood-red', 'text-white');
        orderBtn.classList.remove('bg-zinc-300', 'text-zinc-800');
        foodBtn.classList.remove('bg-blood-red', 'text-white');
        foodBtn.classList.add('bg-zinc-300', 'text-zinc-800');
    });

    // Food Modal
    const foodModal = document.getElementById('foodModalReusable');
    const modalTitle = document.getElementById('modalTitleReusable');
    const foodForm = document.getElementById('foodFormReusable');
    const modalFoodId = document.getElementById('modalFoodId');
    const modalName = document.getElementById('modalName');
    const modalPrice = document.getElementById('modalPrice');
    const modalDescription = document.getElementById('modalDescription');
    const modalImageUrl = document.getElementById('modalImageUrl');
    const closeModal = document.getElementById('closeModalReusable');
    const cancelModal = document.getElementById('cancelModalReusable');
    const submitModal = document.getElementById('submitModalReusable');

    document.getElementById('addFoodBtn').addEventListener('click', () => {
        modalTitle.textContent = "Add New Food";
        foodForm.action = "${pageContext.request.contextPath}/admin/food/add";
        modalFoodId.value = "";
        modalName.value = "";
        modalPrice.value = 0;
        modalDescription.value = "";
        modalImageUrl.value = "";
        submitModal.textContent = "Save";
        foodModal.classList.remove('hidden');
    });

    document.querySelectorAll('.editBtn').forEach(btn => {
        btn.addEventListener('click', (e) => {
            e.preventDefault();
            modalTitle.textContent = "Edit Food Item";
            modalFoodId.value = btn.dataset.id;
            modalName.value = btn.dataset.name;
            modalPrice.value = btn.dataset.price || 0;
            modalDescription.value = btn.dataset.description;
            modalImageUrl.value = btn.dataset.imageurl;
            submitModal.textContent = "Update";
            foodForm.action = "${pageContext.request.contextPath}/admin/food/update";
            foodModal.classList.remove('hidden');
        });
    });

    function closeFoodModal() {
        foodModal.classList.add('hidden');
    }
    closeModal.addEventListener('click', closeFoodModal);
    cancelModal.addEventListener('click', closeFoodModal);
    foodModal.addEventListener('click', (e) => { if (e.target === foodModal) closeFoodModal(); });
</script>

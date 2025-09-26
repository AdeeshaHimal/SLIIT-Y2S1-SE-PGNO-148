<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Admin Dashboard</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="min-h-screen bg-gray-100">
<div class="max-w-6xl mx-auto p-10">
    <h1 class="text-3xl font-bold text-gray-800 mb-10">Admin Dashboard</h1>

    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6">
        <!-- Food Item Management -->
        <a href="/food-item-management" class="bg-white shadow-md rounded-2xl p-6 hover:shadow-lg transition">
            <h2 class="text-xl font-semibold text-gray-700 mb-2">Food Item Management</h2>
            <p class="text-gray-500 text-sm">Manage food items in the system</p>
        </a>

        <!-- Order Management -->
        <a href="/order-management" class="bg-white shadow-md rounded-2xl p-6 hover:shadow-lg transition">
            <h2 class="text-xl font-semibold text-gray-700 mb-2">Order Management</h2>
            <p class="text-gray-500 text-sm">Track and update customer orders</p>
        </a>

        <!-- Payment Management -->
        <a href="/payment-management" class="bg-white shadow-md rounded-2xl p-6 hover:shadow-lg transition">
            <h2 class="text-xl font-semibold text-gray-700 mb-2">Payment Management</h2>
            <p class="text-gray-500 text-sm">Handle transactions and payments</p>
        </a>

        <!-- Booking Management -->
        <a href="/booking-management" class="bg-white shadow-md rounded-2xl p-6 hover:shadow-lg transition">
            <h2 class="text-xl font-semibold text-gray-700 mb-2">Booking Management</h2>
            <p class="text-gray-500 text-sm">Oversee and manage bookings</p>
        </a>
    </div>
</div>
</body>
</html>

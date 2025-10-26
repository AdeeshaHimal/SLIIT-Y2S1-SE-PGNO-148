<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <link rel="preconnect" href="https://fonts.gstatic.com/" crossorigin/>
    <link href="https://fonts.googleapis.com/css2?display=swap&family=Plus+Jakarta+Sans:wght@400;500;600;700;800" rel="stylesheet"/>
    <title>Movie House Admin - User Management</title>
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
                <li><a href="/admin/users" class="flex items-center gap-3 px-4 py-3 bg-blood-red text-white rounded-lg font-semibold shadow-md">
                    <span class="material-symbols-outlined text-lg">group</span>Users</a></li>
                <li><a href="/admin/movies" class="flex items-center gap-3 px-4 py-3 text-zinc-700 dark:text-zinc-300 hover:bg-zinc-100 dark:hover:bg-zinc-700 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">movie</span>Movies</a></li>
                <li><a href="/admin/seats" class="flex items-center gap-3 px-4 py-3 text-zinc-700 dark:text-zinc-300 hover:bg-zinc-100 dark:hover:bg-zinc-700 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">event_seat</span>Seats</a></li>
                <li><a href="/admin/bookings" class="flex items-center gap-3 px-4 py-3 text-zinc-700 dark:text-zinc-300 hover:bg-zinc-100 dark:hover:bg-zinc-700 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">confirmation_number</span>Bookings</a></li>
                <li><a href="/admin/food" class="flex items-center gap-3 px-4 py-3 text-zinc-700 dark:text-zinc-300 hover:bg-zinc-100 dark:hover:bg-zinc-700 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">restaurant</span>Food</a></li>
                <li><a href="/admin/feedback" class="flex items-center gap-3 px-4 py-3 text-zinc-700 dark:text-zinc-300 hover:bg-zinc-100 dark:hover:bg-zinc-700 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">feedback</span>Feedback</a></li>
            </ul>
        </nav>
    </aside>

    <!-- Main Content -->
    <div class="flex flex-1 flex-col">
        <header class="flex h-16 items-center justify-between border-b border-zinc-800 px-6 bg-black shadow-lg">
            <h2 class="text-2xl font-bold text-white">User Management</h2>
            <div class="flex items-center gap-4">
                <div class="flex flex-col items-end">
                    <span class="text-sm font-semibold text-zinc-200">${loggedInUser.name}</span>
                    <span class="text-xs text-zinc-400">${loggedInUser.role}</span>
                </div>
                <a href="${pageContext.request.contextPath}/logout" class="text-red-400 hover:text-red-500 text-sm">Logout</a>
            </div>
        </header>

        <!-- Main Body -->
        <main class="flex-1 p-6">
            <!-- Alerts -->
            <c:if test="${not empty success}">
                <div class="mb-4 p-3 rounded bg-green-100 text-green-800 font-medium">${success}</div>
            </c:if>
            <c:if test="${not empty error}">
                <div class="mb-4 p-3 rounded bg-red-100 text-red-800 font-medium">${error}</div>
            </c:if>

            <!-- Top Controls -->
            <div class="flex flex-wrap items-center justify-between gap-3 mb-6">
                <h3 class="text-xl font-bold">Registered Users</h3>
                <div class="flex items-center gap-3">
                    <!-- Search -->
                    <form class="flex items-center" action="${pageContext.request.contextPath}/admin/users/search" method="get">
                        <input type="text" name="query" placeholder="Search Users" value="${searchQuery}" class="border border-zinc-300 rounded-l-md px-3 py-2 w-48">
                        <button type="submit" class="bg-blood-red text-white px-4 py-2 rounded-r-md">Search</button>
                    </form>

                    <!-- Role Filter -->
                    <form method="get" action="${pageContext.request.contextPath}/admin/users">
                        <select name="role" onchange="this.form.submit()" class="border border-zinc-300 rounded-md px-2 py-2">
                            <option value="all" ${selectedRole == 'all' ? 'selected' : ''}>All</option>
                            <option value="ADMIN" ${selectedRole == 'ADMIN' ? 'selected' : ''}>Admins</option>
                            <option value="USER" ${selectedRole == 'USER' ? 'selected' : ''}>Users</option>
                        </select>
                    </form>

                    <!-- Create User Button -->
                    <button onclick="document.getElementById('createUserModal').showModal()" class="bg-green-600 hover:bg-green-700 text-white font-medium px-4 py-2 rounded-md">+ Create User</button>
                </div>
            </div>

            <!-- User Table -->
            <div class="overflow-hidden rounded-xl border border-zinc-300 bg-white shadow-md">
                <table class="w-full text-sm">
                    <thead class="bg-zinc-100">
                    <tr>
                        <c:if test="${selectedRole == 'ADMIN'}">
                            <th class="px-4 py-3 text-left font-semibold">Admin ID</th>
                        </c:if>
                        <th class="px-4 py-3 text-left font-semibold">ID</th>
                        <th class="px-4 py-3 text-left font-semibold">Name</th>
                        <th class="px-4 py-3 text-left font-semibold">Email</th>
                        <th class="px-4 py-3 text-left font-semibold">Phone</th>
                        <th class="px-4 py-3 text-left font-semibold">Role</th>
                        <th class="px-4 py-3 text-left font-semibold">Password</th>
                        <th class="px-4 py-3 text-left font-semibold">Created At</th>
                        <th class="px-4 py-3 text-left font-semibold">Actions</th>
                    </tr>
                    </thead>
                    <tbody class="divide-y divide-zinc-200">
                    <c:forEach var="user" items="${users}">
                        <tr class="hover:bg-zinc-50">
                            <c:if test="${selectedRole == 'ADMIN'}">
                                <td class="px-4 py-3">${user.adminId}</td>
                            </c:if>
                            <td class="px-4 py-3 font-semibold">${user.id}</td>
                            <td class="px-4 py-3">${user.name}</td>
                            <td class="px-4 py-3">${user.email}</td>
                            <td class="px-4 py-3">${user.phone}</td>
                            <td class="px-4 py-3">${user.role}</td>
                            <td class="px-4 py-3">${user.password}</td>
                            <td class="px-4 py-3">${user.createdAt}</td>
                            <td class="px-4 py-3 flex gap-3">
                                <button class="text-blue-600 hover:underline"
                                        onclick="openEditModal('${user.id}','${user.name}','${user.email}','${user.phone}','${user.role}','${user.password}','${user.adminId}')">Edit</button>
                                <form action="${pageContext.request.contextPath}/admin/users/delete" method="post" style="display:inline;">
                                    <input type="hidden" name="id" value="${user.id}">
                                    <button type="submit" class="text-red-600 hover:underline" onclick="return confirm('Delete this user?')">Delete</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </main>
    </div>
</div>

<!-- Modals unchanged -->
<!-- Create User Modal -->
<dialog id="createUserModal" class="rounded-lg p-6 bg-white shadow-xl w-96">
    <form method="post" action="${pageContext.request.contextPath}/admin/users/create" class="space-y-4">
        <h3 class="text-lg font-bold mb-2">Create New User</h3>
        <input type="text" name="name" placeholder="Full Name" required class="w-full border px-3 py-2 rounded-md">
        <input type="email" name="email" placeholder="Email" required class="w-full border px-3 py-2 rounded-md">
        <input type="text" name="phone" placeholder="Phone" class="w-full border px-3 py-2 rounded-md">
        <input type="password" name="password" placeholder="Password" required class="w-full border px-3 py-2 rounded-md">
        <input type="password" name="confirmPassword" placeholder="Confirm Password" required class="w-full border px-3 py-2 rounded-md">
        <select name="role" required class="w-full border px-3 py-2 rounded-md">
            <option value="USER">User</option>
            <option value="ADMIN">Admin</option>
        </select>
        <div class="flex justify-end gap-3 pt-2">
            <button type="button" onclick="document.getElementById('createUserModal').close()" class="px-4 py-2 bg-zinc-200 rounded-md">Cancel</button>
            <button type="submit" class="px-4 py-2 bg-green-600 text-white rounded-md">Create</button>
        </div>
    </form>
</dialog>

<!-- Edit User Modal -->
<dialog id="editUserModal" class="rounded-lg p-6 bg-white shadow-xl w-96">
    <form method="post" action="${pageContext.request.contextPath}/admin/users/edit" class="space-y-4">
        <h3 class="text-lg font-bold mb-2">Edit User</h3>
        <input type="hidden" name="id" id="editUserId">
        <input type="text" name="name" id="editUserName" required class="w-full border px-3 py-2 rounded-md">
        <input type="email" name="email" id="editUserEmail" readonly class="w-full border px-3 py-2 rounded-md bg-zinc-100">
        <input type="text" name="phone" id="editUserPhone" class="w-full border px-3 py-2 rounded-md">
        <input type="password" name="password" id="editUserPassword" class="w-full border px-3 py-2 rounded-md">
        <div class="flex justify-end gap-3 pt-2">
            <button type="button" onclick="document.getElementById('editUserModal').close()" class="px-4 py-2 bg-zinc-200 rounded-md">Cancel</button>
            <button type="submit" class="px-4 py-2 bg-blue-600 text-white rounded-md">Update</button>
        </div>
    </form>
</dialog>

<script>
    function openEditModal(id, name, email, phone, role, password, adminId) {
        const modal = document.getElementById('editUserModal');
        document.getElementById('editUserId').value = id;
        document.getElementById('editUserName').value = name;
        document.getElementById('editUserEmail').value = email;
        document.getElementById('editUserPhone').value = phone;
        document.getElementById('editUserPassword').value = password;
        modal.showModal();
    }
</script>
</body>
</html>

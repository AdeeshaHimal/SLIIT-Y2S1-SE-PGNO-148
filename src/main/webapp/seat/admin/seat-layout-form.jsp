<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <link rel="preconnect" href="https://fonts.gstatic.com/" crossorigin/>
    <link href="https://fonts.googleapis.com/css2?display=swap&family=Plus+Jakarta+Sans:wght@400;500;600;700;800" rel="stylesheet"/>
    <title>Movie House Admin - ${layout != null ? 'Edit' : 'Create'} Seat Layout</title>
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
    <aside class="w-64 bg-white border-r border-gray-300 shadow-lg">
        <div class="flex h-16 items-center justify-center border-b border-gray-300 bg-black">
            <div class="flex items-center gap-3">
                <svg class="h-8 w-8 text-red-600" fill="none" viewBox="0 0 48 48" xmlns="http://www.w3.org/2000/svg">
                    <path d="M36.7 44c-2.7 0-5.1-4.2-6.3-10.3C29.1 39.8 26.7 44 24 44s-5.1-4.2-6.4-10.3C16.4 39.8 14 44 11.3 44 7.3 44 4 35 4 24S7.3 4 11.3 4c2.7 0 5.1 4.2 6.4 10.3C18.9 8.2 21.3 4 24 4c2.7 0 5.1 4.2 6.4 10.3C31.6 8.2 34 4 36.7 4 40.7 4 44 13 44 24s-3.3 20-7.3 20Z" fill="currentColor"></path>
                </svg>
                <h1 class="text-xl font-bold text-white">Movie House</h1>
            </div>
        </div>
        <nav class="p-4">
            <ul class="space-y-2">
                <li><a href="${pageContext.request.contextPath}/admin" class="flex items-center gap-3 px-4 py-3 text-gray-700 hover:bg-gray-100 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">dashboard</span>Dashboard</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/users" class="flex items-center gap-3 px-4 py-3 text-gray-700 hover:bg-gray-100 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">group</span>Users</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/movies" class="flex items-center gap-3 px-4 py-3 text-gray-700 hover:bg-gray-100 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">movie</span>Movies</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/seats" class="flex items-center gap-3 px-4 py-3 bg-red-600 text-white rounded-lg font-semibold shadow-md">
                    <span class="material-symbols-outlined text-lg">event_seat</span>Seats</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/bookings" class="flex items-center gap-3 px-4 py-3 text-gray-700 hover:bg-gray-100 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">confirmation_number</span>Bookings</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/food" class="flex items-center gap-3 px-4 py-3 text-gray-700 hover:bg-gray-100 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">restaurant</span>Food</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/feedback" class="flex items-center gap-3 px-4 py-3 text-gray-700 hover:bg-gray-100 rounded-lg font-medium transition-all duration-200">
                    <span class="material-symbols-outlined text-lg">feedback</span>Feedback</a></li>
            </ul>
        </nav>
    </aside>

    <!-- Main Content -->
    <div class="flex-1 flex flex-col">
        <!-- Header -->
        <header class="flex h-16 items-center justify-between border-b border-gray-800 px-6 bg-black shadow-lg">
            <h2 class="text-2xl font-bold text-white">
                <c:choose>
                    <c:when test="${layout != null}">Edit Seat Layout</c:when>
                    <c:otherwise>Create Seat Layout</c:otherwise>
                </c:choose>
            </h2>
            <div class="flex items-center gap-4">
                <div class="flex flex-col items-end">
                    <span class="text-sm font-semibold text-gray-200">${loggedInUser.name}</span>
                    <span class="text-xs text-gray-400">${loggedInUser.role}</span>
                </div>
                <a href="${pageContext.request.contextPath}/logout" class="text-red-400 hover:text-red-500 text-sm">Logout</a>
            </div>
        </header>

        <!-- Main Body -->
        <main class="flex-1 p-6">
            <div class="max-w-4xl mx-auto">
                <!-- Top Controls -->
                <div class="flex flex-wrap items-center justify-between gap-3 mb-6">
                    <h3 class="text-xl font-bold">${layout != null ? 'Edit' : 'Create'} Seat Layout</h3>
                    <a href="/admin/seats" class="bg-gray-600 hover:bg-gray-700 text-white font-medium px-4 py-2 rounded-md flex items-center gap-1">
                        <span class="material-symbols-outlined text-base">arrow_back</span>Back to Layouts
                    </a>
                </div>

                <form method="post"
                      action="<c:url value='${layout != null ? "/admin/seats/layouts/update" : "/admin/seats/layouts/save"}'/>"
                      class="space-y-6">

                    <c:if test="${layout != null}">
                        <input type="hidden" name="layoutId" value="${layout.layoutId}" />
                    </c:if>

                    <!-- Basic Info -->
                    <div class="bg-white p-6 rounded-xl border border-gray-300 shadow-lg">
                        <h3 class="text-lg font-semibold text-gray-900 mb-4 flex items-center gap-2">
                            <span class="material-symbols-outlined text-red-600">info</span>
                            Basic Information
                        </h3>
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                            <div>
                                <label for="layoutName" class="block text-sm font-medium text-gray-700 mb-2">Layout Name</label>
                                <input type="text" id="layoutName" name="layoutName" required
                                       value="<c:out value='${layout != null ? layout.layoutName : ""}'/>"
                                       class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-red-600 focus:border-transparent"
                                       placeholder="Enter layout name">
                            </div>
                            <div>
                                <label for="description" class="block text-sm font-medium text-gray-700 mb-2">Description</label>
                                <input type="text" id="description" name="description"
                                       value="<c:out value='${layout != null ? layout.description : ""}'/>"
                                       class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-red-600 focus:border-transparent"
                                       placeholder="Enter description">
                            </div>
                        </div>
                    </div>

                    <!-- Seat Configuration -->
                    <div class="bg-white p-6 rounded-xl border border-gray-300 shadow-lg">
                        <h3 class="text-lg font-semibold text-gray-900 mb-4 flex items-center gap-2">
                            <span class="material-symbols-outlined text-red-600">settings</span>
                            Seat Configuration
                        </h3>
                        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
                            <div>
                                <label for="rows" class="block text-sm font-medium text-gray-700 mb-2">Number of Rows</label>
                                <input type="number" id="rows" name="rows" min="1" max="20" required
                                       value="<c:out value='${layout != null ? layout.rows : ""}'/>"
                                       class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-red-600 focus:border-transparent"
                                       onchange="updateSeatPreview()">
                            </div>
                            <div>
                                <label for="columns" class="block text-sm font-medium text-gray-700 mb-2">Seats per Row</label>
                                <input type="number" id="columns" name="columns" min="1" max="30" required
                                       value="<c:out value='${layout != null ? layout.columns : ""}'/>"
                                       class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-red-600 focus:border-transparent"
                                       onchange="updateSeatPreview()">
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700 mb-2">Total Seats</label>
                                <input type="hidden" id="totalSeats" name="totalSeats" value="<c:out value='${layout != null ? layout.totalSeats : ""}'/>"/>
                                <input type="number" id="totalSeatsPreview" readonly
                                       value="<c:out value='${layout != null ? layout.totalSeats : ""}'/>"
                                       class="w-full px-3 py-2 border border-gray-300 rounded-md bg-gray-50 cursor-not-allowed">
                            </div>
                        </div>
                    </div>

                    <!-- Seat Categories -->
                    <div class="bg-white p-6 rounded-xl border border-gray-300 shadow-lg">
                        <h3 class="text-lg font-semibold text-gray-900 mb-4 flex items-center gap-2">
                            <span class="material-symbols-outlined text-red-600">category</span>
                            Seat Categories & Prices
                        </h3>
                        <div id="categoryContainer" class="space-y-4">
                            <c:if test="${layout != null && layout.seatCategories != null}">
                                <c:forEach var="cat" items="${layout.seatCategories}">
                                    <div class="grid grid-cols-1 md:grid-cols-3 gap-4 items-end">
                                        <div>
                                            <label class="block text-sm font-medium text-gray-700 mb-2">Category Name</label>
                                            <input type="text" name="categoryName[]" placeholder="e.g., VIP, Standard" required
                                                   value="${cat.categoryName}"
                                                   class="w-full px-3 py-2 border border-gray-300 rounded-md">
                                        </div>
                                        <div>
                                            <label class="block text-sm font-medium text-gray-700 mb-2">Price (LKR)</label>
                                            <input type="number" name="categoryPrice[]" placeholder="0.00" required min="0" step="0.01"
                                                   value="${cat.priceLKR}"
                                                   class="w-full px-3 py-2 border border-gray-300 rounded-md">
                                        </div>
                                        <div>
                                            <button type="button" onclick="removeCategory(this)"
                                                    class="px-4 py-2 bg-red-600 hover:bg-red-700 text-white rounded-md flex items-center gap-1 w-full justify-center">
                                                <span class="material-symbols-outlined text-sm">delete</span>Remove
                                            </button>
                                        </div>
                                    </div>
                                </c:forEach>
                            </c:if>
                        </div>
                        <button type="button" onclick="addCategory()"
                                class="mt-4 px-4 py-2 bg-blue-600 hover:bg-blue-700 text-white rounded-md flex items-center gap-1">
                            <span class="material-symbols-outlined text-sm">add</span>Add Category
                        </button>
                    </div>

                    <!-- Seat Preview -->
                    <div class="bg-white p-6 rounded-xl border border-gray-300 shadow-lg">
                        <h3 class="text-lg font-semibold text-gray-900 mb-4 flex items-center gap-2">
                            <span class="material-symbols-outlined text-red-600">visibility</span>
                            Seat Preview
                        </h3>
                        <div class="bg-gray-100 p-6 rounded-lg border border-gray-200">
                            <div class="text-center text-sm text-gray-600 mb-4 font-medium py-2 bg-gray-200 rounded">Screen</div>
                            <div id="seatPreview" class="grid gap-2 justify-center p-4 bg-gray-100 rounded-lg"></div>
                        </div>
                    </div>

                    <!-- Actions -->
                    <div class="flex justify-end space-x-4 pt-6">
                        <a href="/admin/seats" class="px-6 py-2 border border-gray-300 text-gray-700 rounded-md hover:bg-gray-50 transition-colors flex items-center gap-1">
                            <span class="material-symbols-outlined text-sm">close</span>Cancel
                        </a>
                        <button type="submit" class="bg-green-600 hover:bg-green-700 text-white font-medium px-6 py-2 rounded-md flex items-center gap-1">
                            <span class="material-symbols-outlined text-sm">${layout != null ? 'update' : 'add'}</span>
                            <c:choose>
                                <c:when test="${layout != null}">Update Layout</c:when>
                                <c:otherwise>Create Layout</c:otherwise>
                            </c:choose>
                        </button>
                    </div>
                </form>
            </div>
        </main>
    </div>
</div>

<script>
    function updateSeatPreview() {
        const rows = parseInt(document.getElementById('rows').value) || 0;
        const columns = parseInt(document.getElementById('columns').value) || 0;
        const totalSeats = rows * columns;

        document.getElementById('totalSeats').value = totalSeats;
        document.getElementById('totalSeatsPreview').value = totalSeats;

        const preview = document.getElementById('seatPreview');
        preview.innerHTML = '';

        if (rows > 0 && columns > 0) {
            preview.style.gridTemplateColumns = `repeat(${columns}, 1fr)`;
            for (let i = 0; i < totalSeats; i++) {
                const seat = document.createElement('div');
                seat.className = 'w-6 h-6 bg-gray-400 rounded-sm hover:bg-red-600 transition-colors cursor-pointer';
                seat.title = `Seat ${Math.floor(i/columns) + 1}-${(i % columns) + 1}`;
                preview.appendChild(seat);
            }
        }
    }

    function addCategory() {
        const container = document.getElementById('categoryContainer');
        const div = document.createElement('div');
        div.className = "grid grid-cols-1 md:grid-cols-3 gap-4 items-end";

        div.innerHTML = `
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Category Name</label>
                <input type="text" name="categoryName[]" placeholder="e.g., VIP, Standard" required
                       class="w-full px-3 py-2 border border-gray-300 rounded-md">
            </div>
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Price (LKR)</label>
                <input type="number" name="categoryPrice[]" placeholder="0.00" required min="0" step="0.01"
                       class="w-full px-3 py-2 border border-gray-300 rounded-md">
            </div>
            <div>
                <button type="button" onclick="removeCategory(this)"
                        class="px-4 py-2 bg-red-600 hover:bg-red-700 text-white rounded-md flex items-center gap-1 w-full justify-center">
                    <span class="material-symbols-outlined text-sm">delete</span>Remove
                </button>
            </div>
        `;
        container.appendChild(div);
    }

    function removeCategory(button) {
        button.closest('.grid').remove();
    }

    document.addEventListener('DOMContentLoaded', updateSeatPreview);
</script>
</body>
</html>

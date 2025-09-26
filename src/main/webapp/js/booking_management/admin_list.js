/**
 * Booking Management
 * Handles CRUD operations for bookings
 */
class BookingManagement {
    constructor() {
        this.bookings = [];
        this.filteredBookings = [];
        this.currentBookingId = null;
        
        // DOM Elements
        this.bookingsTableBody = document.getElementById('bookingsTableBody');
        this.emptyState = document.getElementById('emptyState');
        this.loadingState = document.getElementById('loadingState');
        this.searchInput = document.getElementById('searchInput');
        this.dateFilter = document.getElementById('dateFilter');
        this.clearFiltersBtn = document.getElementById('clearFilters');
        this.editBookingModal = document.getElementById('editBookingModal');
        this.deleteConfirmModal = document.getElementById('deleteConfirmModal');
        this.toast = document.getElementById('toast');
        
        // Initialize
        this.init();
    }
    
    /**
     * Initialize the application
     */
    init() {
        this.loadBookings();
        this.setupEventListeners();
    }
    
    /**
     * Set up event listeners
     */
    setupEventListeners() {
        // Search and filter
        this.searchInput.addEventListener('input', () => this.filterBookings());
        this.dateFilter.addEventListener('change', () => this.filterBookings());
        this.clearFiltersBtn.addEventListener('click', () => this.clearFilters());
        
        // Close modals
        document.querySelectorAll('.closeModal').forEach(btn => {
            btn.addEventListener('click', () => {
                this.editBookingModal.classList.add('hidden');
                this.deleteConfirmModal.classList.add('hidden');
            });
        });
        
        // Edit booking form submission
        document.getElementById('editBookingForm').addEventListener('submit', (e) => {
            e.preventDefault();
            this.updateBooking();
        });
        
        // Delete confirmation
        document.getElementById('confirmDeleteBtn').addEventListener('click', () => {
            this.deleteBooking();
        });
    }
    
    /**
     * Load all bookings from the API
     */
    loadBookings() {
        this.showLoading(true);
        
        fetch('/api/bookings')
            .then(response => {
                if (!response.ok) {
                    throw new Error('Failed to fetch bookings');
                }
                return response.json();
            })
            .then(data => {
                this.bookings = data;
                this.filteredBookings = [...this.bookings];
                this.renderBookings();
                this.showLoading(false);
            })
            .catch(error => {
                console.error('Error loading bookings:', error);
                this.showToast('Error loading bookings', 'error');
                this.showLoading(false);
            });
    }
    
    /**
     * Render bookings in the table
     */
    renderBookings() {
        this.bookingsTableBody.innerHTML = '';
        
        if (this.filteredBookings.length === 0) {
            this.emptyState.classList.remove('hidden');
            return;
        }
        
        this.emptyState.classList.add('hidden');
        
        this.filteredBookings.forEach(booking => {
            const row = document.createElement('tr');
            
            // Format date for display
            const bookingDate = new Date(booking.bookingDate);
            const formattedDate = bookingDate.toLocaleString();
            
            // Status based on deleteStatus
            const statusClass = booking.deleteStatus ? 'bg-red-100 text-red-800' : 'bg-green-100 text-green-800';
            const statusText = booking.deleteStatus ? 'Cancelled' : 'Active';
            
            row.innerHTML = `
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">${booking.id}</td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">${booking.bookedBy}</td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">${booking.bookedMovieName}</td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">${formattedDate}</td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">${booking.numOfSeats}</td>
                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">$${booking.totalAmount.toFixed(2)}</td>
                <td class="px-6 py-4 whitespace-nowrap">
                    <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full ${statusClass}">
                        ${statusText}
                    </span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-right text-sm font-medium">
                    <button class="text-blue-600 hover:text-blue-900 mr-3 edit-btn" data-id="${booking.id}">
                        <i class="fas fa-edit"></i>
                    </button>
                    <button class="text-red-600 hover:text-red-900 delete-btn" data-id="${booking.id}">
                        <i class="fas fa-trash-alt"></i>
                    </button>
                </td>
            `;
            
            this.bookingsTableBody.appendChild(row);
        });
        
        // Add event listeners to edit and delete buttons
        this.addTableButtonListeners();
    }
    
    /**
     * Add event listeners to table buttons
     */
    addTableButtonListeners() {
        // Edit buttons
        document.querySelectorAll('.edit-btn').forEach(btn => {
            btn.addEventListener('click', () => {
                const bookingId = parseInt(btn.getAttribute('data-id'));
                this.openEditModal(bookingId);
            });
        });
        
        // Delete buttons
        document.querySelectorAll('.delete-btn').forEach(btn => {
            btn.addEventListener('click', () => {
                const bookingId = parseInt(btn.getAttribute('data-id'));
                this.openDeleteModal(bookingId);
            });
        });
    }
    
    /**
     * Filter bookings based on search input and date filter
     */
    filterBookings() {
        const searchTerm = this.searchInput.value.toLowerCase();
        const dateFilter = this.dateFilter.value;
        
        this.filteredBookings = this.bookings.filter(booking => {
            // Search term filter
            const matchesSearch = !searchTerm || 
                booking.bookedMovieName.toLowerCase().includes(searchTerm) || 
                booking.bookedBy.toLowerCase().includes(searchTerm);
            
            // Date filter
            let matchesDate = true;
            if (dateFilter) {
                const bookingDate = new Date(booking.bookingDate);
                const filterDate = new Date(dateFilter);
                
                matchesDate = bookingDate.toDateString() === filterDate.toDateString();
            }
            
            return matchesSearch && matchesDate;
        });
        
        this.renderBookings();
    }
    
    /**
     * Clear all filters
     */
    clearFilters() {
        this.searchInput.value = '';
        this.dateFilter.value = '';
        this.filteredBookings = [...this.bookings];
        this.renderBookings();
    }
    
    /**
     * Open the edit booking modal
     */
    openEditModal(bookingId) {
        const booking = this.bookings.find(b => b.id === bookingId);
        if (!booking) return;
        
        this.currentBookingId = bookingId;
        
        // Populate form fields
        document.getElementById('editBookingId').value = booking.id;
        document.getElementById('editBookedBy').value = booking.bookedBy;
        document.getElementById('editMovieName').value = booking.bookedMovieName;
        document.getElementById('editMovieId').value = booking.bookedMovieId;
        
        // Format date for datetime-local input
        const bookingDate = new Date(booking.bookingDate);
        const formattedDate = bookingDate.toISOString().slice(0, 16);
        document.getElementById('editBookingDate').value = formattedDate;
        
        document.getElementById('editNumOfSeats').value = booking.numOfSeats;
        document.getElementById('editTotalAmount').value = booking.totalAmount;
        
        // Show modal
        this.editBookingModal.classList.remove('hidden');
    }
    
    /**
     * Open the delete confirmation modal
     */
    openDeleteModal(bookingId) {
        this.currentBookingId = bookingId;
        this.deleteConfirmModal.classList.remove('hidden');
    }
    
    /**
     * Update a booking
     */
    updateBooking() {
        // Get form values
        const id = this.currentBookingId;
        const bookedMovieName = document.getElementById('editMovieName').value.trim();
        const bookedMovieId = parseInt(document.getElementById('editMovieId').value);
        const bookingDateStr = document.getElementById('editBookingDate').value;
        const numOfSeats = parseInt(document.getElementById('editNumOfSeats').value);
        const totalAmount = parseFloat(document.getElementById('editTotalAmount').value);
        
        // Validate form
        if (!this.validateBookingForm()) {
            return;
        }
        
        // Create request body
        const bookingData = {
            bookedMovieName,
            bookedMovieId,
            bookingDate: new Date(bookingDateStr),
            numOfSeats,
            totalAmount
        };
        
        // Send update request
        fetch(`/api/bookings/${id}`, {
            method: 'PUT',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(bookingData)
        })
        .then(response => {
            if (!response.ok) {
                throw new Error('Failed to update booking');
            }
            return response.json();
        })
        .then(updatedBooking => {
            // Update local data
            const index = this.bookings.findIndex(b => b.id === id);
            if (index !== -1) {
                this.bookings[index] = {
                    ...this.bookings[index],
                    ...bookingData,
                    bookingDate: updatedBooking.bookingDate
                };
            }
            
            // Update filtered data and re-render
            this.filterBookings();
            
            // Close modal and show success message
            this.editBookingModal.classList.add('hidden');
            this.showToast('Booking updated successfully', 'success');
        })
        .catch(error => {
            console.error('Error updating booking:', error);
            this.showToast('Error updating booking', 'error');
        });
    }
    
    /**
     * Delete a booking
     */
    deleteBooking() {
        const id = this.currentBookingId;
        
        fetch(`/api/bookings/${id}`, {
            method: 'DELETE'
        })
        .then(response => {
            if (!response.ok) {
                throw new Error('Failed to delete booking');
            }
            
            // Remove from local data
            this.bookings = this.bookings.filter(b => b.id !== id);
            
            // Update filtered data and re-render
            this.filterBookings();
            
            // Close modal and show success message
            this.deleteConfirmModal.classList.add('hidden');
            this.showToast('Booking deleted successfully', 'success');
        })
        .catch(error => {
            console.error('Error deleting booking:', error);
            this.showToast('Error deleting booking', 'error');
        });
    }
    
    /**
     * Validate the booking form
     */
    validateBookingForm() {
        let isValid = true;
        
        // Movie name validation
        const movieNameInput = document.getElementById('editMovieName');
        const movieName = movieNameInput.value.trim();
        if (!movieName) {
            this.showInputError(movieNameInput, 'Movie name is required');
            isValid = false;
        } else {
            this.hideInputError(movieNameInput);
        }
        
        // Movie ID validation
        const movieIdInput = document.getElementById('editMovieId');
        const movieId = movieIdInput.value.trim();
        if (!movieId || isNaN(parseInt(movieId)) || parseInt(movieId) <= 0) {
            this.showInputError(movieIdInput, 'Valid movie ID is required');
            isValid = false;
        } else {
            this.hideInputError(movieIdInput);
        }
        
        // Booking date validation
        const bookingDateInput = document.getElementById('editBookingDate');
        const bookingDate = bookingDateInput.value;
        if (!bookingDate) {
            this.showInputError(bookingDateInput, 'Booking date is required');
            isValid = false;
        } else {
            this.hideInputError(bookingDateInput);
        }
        
        // Number of seats validation
        const numOfSeatsInput = document.getElementById('editNumOfSeats');
        const numOfSeats = numOfSeatsInput.value.trim();
        if (!numOfSeats || isNaN(parseInt(numOfSeats)) || parseInt(numOfSeats) <= 0) {
            this.showInputError(numOfSeatsInput, 'Number of seats must be greater than 0');
            isValid = false;
        } else {
            this.hideInputError(numOfSeatsInput);
        }
        
        // Total amount validation
        const totalAmountInput = document.getElementById('editTotalAmount');
        const totalAmount = totalAmountInput.value.trim();
        if (!totalAmount || isNaN(parseFloat(totalAmount)) || parseFloat(totalAmount) < 0) {
            this.showInputError(totalAmountInput, 'Total amount must be a valid number');
            isValid = false;
        } else {
            this.hideInputError(totalAmountInput);
        }
        
        return isValid;
    }
    
    /**
     * Show input error message
     */
    showInputError(inputElement, message) {
        inputElement.classList.add('border-red-500');
        const errorElement = inputElement.nextElementSibling;
        errorElement.textContent = message;
        errorElement.classList.remove('hidden');
    }
    
    /**
     * Hide input error message
     */
    hideInputError(inputElement) {
        inputElement.classList.remove('border-red-500');
        const errorElement = inputElement.nextElementSibling;
        errorElement.classList.add('hidden');
    }
    
    /**
     * Show/hide loading state
     */
    showLoading(show) {
        if (show) {
            this.loadingState.classList.remove('hidden');
            this.emptyState.classList.add('hidden');
        } else {
            this.loadingState.classList.add('hidden');
        }
    }
    
    /**
     * Show toast notification
     */
    showToast(message, type = 'success') {
        const toast = this.toast;
        const toastMessage = document.getElementById('toastMessage');
        const toastIcon = document.getElementById('toastIcon');
        
        // Set message and styling based on type
        toastMessage.textContent = message;
        
        if (type === 'success') {
            toast.className = 'fixed bottom-4 right-4 px-4 py-2 rounded-lg shadow-lg bg-green-500 text-white transform transition-transform duration-300 z-50';
            toastIcon.className = 'fas fa-check-circle mr-2';
        } else {
            toast.className = 'fixed bottom-4 right-4 px-4 py-2 rounded-lg shadow-lg bg-red-500 text-white transform transition-transform duration-300 z-50';
            toastIcon.className = 'fas fa-exclamation-circle mr-2';
        }
        
        // Show toast
        toast.classList.remove('translate-y-20');
        
        // Hide toast after 3 seconds
        setTimeout(() => {
            toast.classList.add('translate-y-20');
        }, 3000);
    }
}

// Initialize booking management when DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    new BookingManagement();
});
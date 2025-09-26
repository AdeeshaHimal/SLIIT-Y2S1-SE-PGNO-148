// Constants
const USER_EMAIL = 'user@user.com';
const API_BASE_URL = '/api/bookings';

class MyBookingsManager {
    constructor() {
        this.bookings = [];
        this.filteredBookings = [];
        this.currentFilter = 'all';
        this.currentSearch = '';
        this.bookingToDelete = null;

        this.initializeApp();
    }

    initializeApp() {
        this.setupEventListeners();
        this.loadUserBookings();
    }

    setupEventListeners() {
        // Search functionality
        const searchInput = document.getElementById('searchBookings');
        searchInput.addEventListener('input', (e) => {
            this.currentSearch = e.target.value.toLowerCase();
            this.filterBookings();
        });

        // Filter functionality
        const filterStatus = document.getElementById('filterStatus');
        filterStatus.addEventListener('change', (e) => {
            this.currentFilter = e.target.value;
            this.filterBookings();
        });

        // Delete modal buttons
        const closeDeleteModal = document.getElementById('closeDeleteModal');
        closeDeleteModal.addEventListener('click', () => {
            this.hideDeleteModal();
        });

        const cancelDelete = document.getElementById('cancelDelete');
        cancelDelete.addEventListener('click', () => {
            this.hideDeleteModal();
        });

        const confirmDelete = document.getElementById('confirmDelete');
        confirmDelete.addEventListener('click', () => {
            this.deleteBooking();
        });

        // Close delete modal when clicking outside
        const deleteModal = document.getElementById('deleteModal');
        deleteModal.addEventListener('click', (e) => {
            if (e.target === deleteModal) {
                this.hideDeleteModal();
            }
        });
    }

    async loadUserBookings() {
        try {
            const response = await fetch(`${API_BASE_URL}/user/${encodeURIComponent(USER_EMAIL)}`);

            if (!response.ok) {
                throw new Error('Failed to fetch bookings');
            }

            const bookings = await response.json();
            console.log('📊 API returned bookings:', bookings.length);

            this.bookings = bookings.map(booking => ({
                ...booking,
                // Parse the booking date properly
                bookingDateTime: new Date(booking.bookingDate)
            }));

            console.log('✅ Processed bookings:', this.bookings.length);

            // FIXED: Call filterBookings instead of renderBookings
            this.filterBookings(); // This will populate filteredBookings and call renderBookings
            this.updateStats();

        } catch (error) {
            this.showError('Failed to load bookings. Please try again.');
            console.error('Error loading bookings:', error);
            // Show empty state on error
            document.getElementById('emptyState').classList.remove('hidden');
        } finally {
            document.getElementById('loadingSpinner').classList.add('hidden');
        }
    }

    filterBookings() {
        const now = new Date();
        console.log('🔍 Filtering bookings...', {
            totalBookings: this.bookings.length,
            currentFilter: this.currentFilter,
            currentSearch: this.currentSearch
        });

        this.filteredBookings = this.bookings.filter(booking => {
            // Search filter
            const matchesSearch = booking.bookedMovieName.toLowerCase().includes(this.currentSearch) ||
                booking.id.toString().includes(this.currentSearch);

            // Status filter
            let matchesFilter = true;
            if (this.currentFilter === 'active') {
                matchesFilter = booking.bookingDateTime > now && !booking.deleteStatus;
            } else if (this.currentFilter === 'upcoming') {
                matchesFilter = booking.bookingDateTime > now && !booking.deleteStatus;
            } else if (this.currentFilter === 'past') {
                matchesFilter = booking.bookingDateTime <= now && !booking.deleteStatus;
            } else if (this.currentFilter === 'all') {
                matchesFilter = !booking.deleteStatus;
            }

            return matchesSearch && matchesFilter;
        });

        console.log('✅ Filtered results:', this.filteredBookings.length);
        this.renderBookings();
    }

    renderBookings() {
        console.log('🎨 Rendering bookings:', this.filteredBookings.length);

        const container = document.getElementById('bookingsContainer');
        const emptyState = document.getElementById('emptyState');

        if (this.filteredBookings.length === 0) {
            container.innerHTML = '';
            emptyState.classList.remove('hidden');
            return;
        }

        emptyState.classList.add('hidden');

        const htmlContent = this.filteredBookings.map(booking => this.createBookingCard(booking)).join('');
        container.innerHTML = htmlContent;

        console.log('✅ Bookings rendered successfully');
    }

    createBookingCard(booking) {
        const now = new Date();
        const bookingDate = booking.bookingDateTime;

        // Handle invalid dates gracefully
        if (!(bookingDate instanceof Date) || isNaN(bookingDate.getTime())) {
            console.warn('Invalid booking date for booking:', booking.id);
            return '';
        }

        const isPast = bookingDate <= now;
        const isUpcoming = bookingDate > now;

        const statusColor = isPast ? 'text-gray-400' : 'text-green-400';
        const statusText = isPast ? 'Completed' : 'Upcoming';

        const formattedDate = bookingDate.toLocaleDateString('en-US', {
            weekday: 'long',
            year: 'numeric',
            month: 'long',
            day: 'numeric',
            hour: '2-digit',
            minute: '2-digit'
        });

        return `
            <div class="bg-netflix-dark-gray rounded-lg p-6 mb-4 hover:bg-netflix-dark-gray/80 transition">
                <div class="flex flex-col lg:flex-row justify-between items-start lg:items-center">
                    <div class="flex-1">
                        <div class="flex flex-col sm:flex-row sm:items-center gap-4 mb-3">
                            <h4 class="text-xl font-bold">${booking.bookedMovieName}</h4>
                            <span class="inline-block bg-netflix-red text-xs px-3 py-1 rounded-full">Booking #${booking.id.toString().padStart(3, '0')}</span>
                            <span class="inline-block ${statusColor} text-sm font-semibold">${statusText}</span>
                        </div>
                        
                        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4 text-sm text-gray-300">
                            <div>
                                <span class="text-gray-400">Movie ID:</span>
                                <span class="ml-2">#${booking.bookedMovieId.toString().padStart(3, '0')}</span>
                            </div>
                            <div>
                                <span class="text-gray-400">Seats:</span>
                                <span class="ml-2">${booking.numOfSeats}</span>
                            </div>
                            <div>
                                <span class="text-gray-400">Date & Time:</span>
                                <span class="ml-2">${formattedDate}</span>
                            </div>
                            <div>
                                <span class="text-gray-400">Amount:</span>
                                <span class="ml-2 font-semibold text-netflix-red">LKR ${booking.totalAmount.toLocaleString()}.00</span>
                            </div>
                        </div>
                    </div>
                    
                    <div class="flex space-x-2 mt-4 lg:mt-0 lg:ml-4">
                        ${isUpcoming ? `
                            <button onclick="bookingsManager.showDeleteModal(${booking.id})" 
                                class="bg-red-600 hover:bg-red-700 px-4 py-2 rounded-lg text-sm font-semibold transition">
                                Delete
                            </button>
                            <div></div>
                        ` : `
                            <div/>
                        `}
                    </div>
                </div>
            </div>
        `;
    }

    updateStats() {
        const now = new Date();
        const activeBookings = this.bookings.filter(booking =>
            booking.bookingDateTime > now && !booking.deleteStatus
        );

        const totalSpent = this.bookings
            .filter(booking => !booking.deleteStatus)
            .reduce((sum, booking) => sum + booking.totalAmount, 0);

        document.getElementById('totalBookings').textContent =
            this.bookings.filter(booking => !booking.deleteStatus).length;
        document.getElementById('activeBookings').textContent = activeBookings.length;
        document.getElementById('totalSpent').textContent =
            `LKR ${totalSpent.toLocaleString()}.00`;
    }

    showDeleteModal(bookingId) {
        this.bookingToDelete = bookingId;
        document.getElementById('deleteModal').classList.remove('hidden');
    }

    hideDeleteModal() {
        this.bookingToDelete = null;
        document.getElementById('deleteModal').classList.add('hidden');
    }

    async deleteBooking() {
        if (!this.bookingToDelete) return;

        try {
            const response = await fetch(`${API_BASE_URL}/${this.bookingToDelete}`, {
                method: 'DELETE'
            });

            if (!response.ok) {
                throw new Error('Failed to delete booking');
            }

            this.hideDeleteModal();
            this.showSuccess('Booking deleted successfully!');

            // Reload bookings after successful deletion
            await this.loadUserBookings();

        } catch (error) {
            this.showError('Failed to delete booking. Please try again.');
            console.error('Error deleting booking:', error);
        }
    }

    viewBookingDetails(bookingId) {
        // Navigate to booking details page or show modal
        alert(`Viewing details for booking #${bookingId}`);
        // window.location.href = `/booking-details.html?id=${bookingId}`;
    }

    showSuccess(message) {
        const successElement = document.getElementById('successMessage');
        document.getElementById('successText').textContent = message;
        successElement.classList.remove('hidden');

        setTimeout(() => {
            successElement.classList.add('hidden');
        }, 3000);
    }

    showError(message) {
        alert(`Error: ${message}`);
    }
}

// Initialize the bookings manager when the DOM is loaded
let bookingsManager;
document.addEventListener('DOMContentLoaded', () => {
    bookingsManager = new MyBookingsManager();
});
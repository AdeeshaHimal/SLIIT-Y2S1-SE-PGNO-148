// Constants
const SEAT_PRICE = 1000;
const USER_EMAIL = 'user@user.com';
const API_BASE_URL = '/api/bookings';

// Dummy movie data
const movies = [
    { id: 1, name: "The Dark Knight", genre: "action", year: 2008, rating: 9.0, duration: "152 min" },
    { id: 2, name: "Inception", genre: "action", year: 2010, rating: 8.8, duration: "148 min" },
    { id: 3, name: "Pulp Fiction", genre: "drama", year: 1994, rating: 8.9, duration: "154 min" },
    { id: 4, name: "The Shawshank Redemption", genre: "drama", year: 1994, rating: 9.3, duration: "142 min" },
    { id: 5, name: "The Godfather", genre: "drama", year: 1972, rating: 9.2, duration: "175 min" },
    { id: 6, name: "The Hangover", genre: "comedy", year: 2009, rating: 7.7, duration: "100 min" }
];

class BookingManager {
    constructor() {
        this.selectedMovie = null;
        this.currentBookingId = null;
        this.initializeApp();
    }

    initializeApp() {
        this.renderMovies();
        this.setupEventListeners();
        this.setDefaultDateTime();
    }

    setupEventListeners() {
        // Seat number change
        const numOfSeats = document.getElementById('numOfSeats');
        numOfSeats.addEventListener('input', (e) => {
            this.updatePriceCalculation();
        });

        // Back to selection button
        const backToSelection = document.getElementById('backToSelection');
        backToSelection.addEventListener('click', () => {
            this.showMovieSelection();
        });

        // Confirm booking button
        const confirmBooking = document.getElementById('confirmBooking');
        confirmBooking.addEventListener('click', () => {
            this.createBooking();
        });

        // Proceed to payment button
        const proceedToPayment = document.getElementById('proceedToPayment');
        proceedToPayment.addEventListener('click', () => {
            this.navigateToPayment();
        });

        // Error modal buttons
        const closeErrorModal = document.getElementById('closeErrorModal');
        closeErrorModal.addEventListener('click', () => {
            this.hideErrorModal();
        });

        const retryBooking = document.getElementById('retryBooking');
        retryBooking.addEventListener('click', () => {
            this.hideErrorModal();
        });

        // Close error modal when clicking outside
        const errorModal = document.getElementById('errorModal');
        errorModal.addEventListener('click', (e) => {
            if (e.target === errorModal) {
                this.hideErrorModal();
            }
        });
    }

    setDefaultDateTime() {
        // Set default booking date to tomorrow at 7:00 PM
        const tomorrow = new Date();
        tomorrow.setDate(tomorrow.getDate() + 1);
        tomorrow.setHours(19, 0, 0, 0);

        const datetimeLocal = tomorrow.toISOString().slice(0, 16);
        document.getElementById('bookingDate').value = datetimeLocal;
    }

    renderMovies() {
        const moviesGrid = document.getElementById('moviesGrid');
        moviesGrid.innerHTML = '';

        movies.forEach(movie => {
            const movieCard = this.createMovieCard(movie);
            moviesGrid.appendChild(movieCard);
        });
    }

    createMovieCard(movie) {
        const card = document.createElement('div');
        card.className = 'bg-black rounded-lg overflow-hidden shadow-lg hover:scale-105 transition-transform duration-300 cursor-pointer';
        card.addEventListener('click', () => this.selectMovie(movie));

        card.innerHTML = `
            <div class="h-48 bg-gradient-to-br from-gray-800 to-netflix-red flex items-center justify-center">
                <span class="text-4xl font-bold text-white">${movie.name.charAt(0)}</span>
            </div>
            <div class="p-4">
                <h4 class="font-bold text-lg mb-2 truncate">${movie.name}</h4>
                <div class="flex justify-between items-center text-sm text-gray-400">
                    <span>${movie.year}</span>
                    <span class="flex items-center">
                        ⭐ ${movie.rating}
                    </span>
                </div>
                <div class="flex justify-between items-center mt-2">
                    <span class="inline-block bg-netflix-dark-gray text-xs px-2 py-1 rounded">${movie.genre}</span>
                    <span class="text-xs text-gray-400">${movie.duration}</span>
                </div>
                <div class="mt-3 text-center">
                    <button class="bg-netflix-red hover:bg-red-700 text-white px-4 py-2 rounded text-sm font-semibold transition">
                        Select Movie
                    </button>
                </div>
            </div>
        `;

        return card;
    }

    selectMovie(movie) {
        this.selectedMovie = movie;
        this.showBookingForm();
        this.updateSelectedMovieInfo();
        this.updatePriceCalculation();
    }

    showMovieSelection() {
        document.getElementById('moviesGrid').classList.remove('hidden');
        document.getElementById('bookingForm').classList.add('hidden');
        document.getElementById('loadingSpinner').classList.add('hidden');
        document.getElementById('successMessage').classList.add('hidden');
    }

    showBookingForm() {
        document.getElementById('moviesGrid').classList.add('hidden');
        document.getElementById('bookingForm').classList.remove('hidden');
        document.getElementById('loadingSpinner').classList.add('hidden');
        document.getElementById('successMessage').classList.add('hidden');
    }

    showLoading() {
        document.getElementById('bookingForm').classList.add('hidden');
        document.getElementById('loadingSpinner').classList.remove('hidden');
    }

    showSuccess() {
        document.getElementById('loadingSpinner').classList.add('hidden');
        document.getElementById('successMessage').classList.remove('hidden');
    }

    updateSelectedMovieInfo() {
        const movieInfo = document.getElementById('selectedMovieInfo');
        movieInfo.innerHTML = `
            <h5 class="font-bold text-lg mb-2">${this.selectedMovie.name}</h5>
            <div class="space-y-2 text-sm">
                <div class="flex justify-between">
                    <span>Genre:</span>
                    <span class="text-gray-300">${this.selectedMovie.genre}</span>
                </div>
                <div class="flex justify-between">
                    <span>Year:</span>
                    <span class="text-gray-300">${this.selectedMovie.year}</span>
                </div>
                <div class="flex justify-between">
                    <span>Rating:</span>
                    <span class="text-gray-300">⭐ ${this.selectedMovie.rating}/10</span>
                </div>
                <div class="flex justify-between">
                    <span>Duration:</span>
                    <span class="text-gray-300">${this.selectedMovie.duration}</span>
                </div>
                <div class="flex justify-between">
                    <span>Movie ID:</span>
                    <span class="text-gray-300">#${this.selectedMovie.id.toString().padStart(3, '0')}</span>
                </div>
            </div>
        `;
    }

    updatePriceCalculation() {
        const numOfSeats = parseInt(document.getElementById('numOfSeats').value) || 1;
        const totalAmount = numOfSeats * SEAT_PRICE;

        document.getElementById('seatsCount').textContent = numOfSeats;
        document.getElementById('totalAmount').textContent = `LKR ${totalAmount.toLocaleString()}.00`;
    }

    async createBooking() {
        // Validate inputs
        if (!this.validateBooking()) {
            return;
        }

        this.showLoading();

        const bookingData = {
            bookedBy: USER_EMAIL,
            bookedMovieName: this.selectedMovie.name,
            bookedMovieId: this.selectedMovie.id,
            bookingDate: document.getElementById('bookingDate').value + ':00',
            numOfSeats: parseInt(document.getElementById('numOfSeats').value),
            totalAmount: parseInt(document.getElementById('numOfSeats').value) * SEAT_PRICE
        };

        try {
            const response = await fetch(API_BASE_URL, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify(bookingData)
            });

            const result = await response.json();

            if (response.ok) {
                this.currentBookingId = result.id;
                this.showSuccess();
            } else {
                throw new Error(result.message || 'Failed to create booking');
            }
        } catch (error) {
            this.showError(error.message);
        }
    }

    validateBooking() {
        const numOfSeats = parseInt(document.getElementById('numOfSeats').value);
        const bookingDate = document.getElementById('bookingDate').value;

        if (!numOfSeats || numOfSeats < 1 || numOfSeats > 10) {
            this.showError('Please enter a valid number of seats (1-10)');
            return false;
        }

        if (!bookingDate) {
            this.showError('Please select a booking date and time');
            return false;
        }

        // Check if booking date is in the future
        const selectedDate = new Date(bookingDate);
        if (selectedDate <= new Date()) {
            this.showError('Please select a future date and time for booking');
            return false;
        }

        return true;
    }

    showError(message) {
        document.getElementById('errorMessage').textContent = message;
        document.getElementById('errorModal').classList.remove('hidden');
        document.getElementById('loadingSpinner').classList.add('hidden');
    }

    hideErrorModal() {
        document.getElementById('errorModal').classList.add('hidden');
    }

    navigateToPayment() {
        if (this.currentBookingId) {
            window.location.href = `/create-payment?type=booking&paidAt=${this.currentBookingId}&totalAmount=${parseInt(document.getElementById('numOfSeats').value) * SEAT_PRICE}`;
        } else {
            this.showError('Booking ID not found. Please try again.');
        }
    }
}

// Initialize the booking manager when the DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    new BookingManager();
});
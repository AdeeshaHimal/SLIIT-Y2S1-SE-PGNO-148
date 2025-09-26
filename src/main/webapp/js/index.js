class MovieApp {
    constructor() {
        this.movies = movies;
        this.filteredMovies = [...this.movies];
        this.currentFilter = 'all';
        this.currentSearch = '';

        this.initializeApp();
    }

    initializeApp() {
        this.renderMovies();
        this.setupEventListeners();
    }

    setupEventListeners() {
        // Search functionality
        const searchInput = document.getElementById('searchInput');
        searchInput.addEventListener('input', (e) => {
            this.currentSearch = e.target.value.toLowerCase();
            this.filterMovies();
        });

        // Filter functionality
        const filterSelect = document.getElementById('filterSelect');
        filterSelect.addEventListener('change', (e) => {
            this.currentFilter = e.target.value;
            this.filterMovies();
        });

        // Modal functionality
        const closeModal = document.getElementById('closeModal');
        closeModal.addEventListener('click', () => {
            this.hideModal();
        });

        // Close modal when clicking outside
        const modal = document.getElementById('movieModal');
        modal.addEventListener('click', (e) => {
            if (e.target === modal) {
                this.hideModal();
            }
        });
    }

    filterMovies() {
        this.filteredMovies = this.movies.filter(movie => {
            const matchesSearch = movie.name.toLowerCase().includes(this.currentSearch);
            const matchesFilter = this.currentFilter === 'all' || movie.genre === this.currentFilter;
            return matchesSearch && matchesFilter;
        });
        this.renderMovies();
    }

    renderMovies() {
        const moviesGrid = document.getElementById('moviesGrid');
        moviesGrid.innerHTML = '';

        this.filteredMovies.forEach(movie => {
            const movieCard = this.createMovieCard(movie);
            moviesGrid.appendChild(movieCard);
        });
    }

    createMovieCard(movie) {
        const card = document.createElement('div');
        card.className = 'bg-netflix-dark-gray rounded-lg overflow-hidden shadow-lg hover:scale-105 transition-transform duration-300 cursor-pointer';
        card.addEventListener('click', () => this.showMovieDetails(movie));

        card.innerHTML = `
            <div class="h-64 bg-gradient-to-br from-gray-800 to-black flex items-center justify-center">
                <span class="text-4xl font-bold text-netflix-red">${movie.name.charAt(0)}</span>
            </div>
            <div class="p-4">
                <h4 class="font-bold text-lg mb-2 truncate">${movie.name}</h4>
                <div class="flex justify-between items-center text-sm text-gray-400">
                    <span>${movie.year}</span>
                    <span class="flex items-center">
                        ⭐ ${movie.rating}
                    </span>
                </div>
                <span class="inline-block bg-netflix-red text-xs px-2 py-1 rounded-full mt-2">${movie.genre}</span>
            </div>
        `;

        return card;
    }

    showMovieDetails(movie) {
        const modal = document.getElementById('movieModal');
        const modalTitle = document.getElementById('modalTitle');
        const modalContent = document.getElementById('modalContent');

        modalTitle.textContent = movie.name;
        modalContent.innerHTML = `
            <div class="space-y-4">
                <div class="grid grid-cols-2 gap-4">
                    <div>
                        <strong>Genre:</strong> ${movie.genre.charAt(0).toUpperCase() + movie.genre.slice(1)}
                    </div>
                    <div>
                        <strong>Year:</strong> ${movie.year}
                    </div>
                    <div>
                        <strong>Rating:</strong> ⭐ ${movie.rating}/10
                    </div>
                    <div>
                        <strong>ID:</strong> #${movie.id.toString().padStart(3, '0')}
                    </div>
                </div>
                <div>
                    <strong>Description:</strong>
                    <p class="text-gray-300 mt-2">${movie.description}</p>
                </div>
                <div class="flex space-x-4 pt-4">
                    <a 
                    href="/create-booking?movieId=${movie.id}&movieName=${movie.name}"
                    class="bg-netflix-red hover:bg-red-700 px-6 py-2 rounded-lg font-semibold transition flex-1">
                     Book Now
                    </a>
                   
                </div>
            </div>
        `;

        modal.classList.remove('hidden');
    }

    hideModal() {
        const modal = document.getElementById('movieModal');
        modal.classList.add('hidden');
    }
}

// Initialize the application when the DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    new MovieApp();
});
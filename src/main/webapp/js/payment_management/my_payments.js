// Constants
const USER_EMAIL = 'user@user.com';
const API_BASE_URL = '/api/payments';

// Payment status colors and icons
const PAYMENT_STATUS = {
    COMPLETED: { color: 'text-green-400', bgColor: 'bg-green-400/10', icon: '✓' },
    PENDING: { color: 'text-yellow-400', bgColor: 'bg-yellow-400/10', icon: '⏳' },
    FAILED: { color: 'text-red-400', bgColor: 'bg-red-400/10', icon: '❌' },
    REFUNDED: { color: 'text-blue-400', bgColor: 'bg-blue-400/10', icon: '↩️' }
};

const PAYMENT_METHODS = {
    CARD: { color: 'text-purple-400', icon: '💳' },
    BANK_TRANSFER: { color: 'text-blue-400', icon: '🏦' },
    CASH: { color: 'text-green-400', icon: '💵' },
    OTHER: { color: 'text-gray-400', icon: '🔧' }
};

class MyPaymentsManager {
    constructor() {
        this.payments = [];
        this.filteredPayments = [];
        this.currentStatusFilter = 'all';
        this.currentMethodFilter = 'all';
        this.currentSearch = '';

        this.initializeApp();
    }

    initializeApp() {
        this.setupEventListeners();
        this.loadUserPayments();
    }

    setupEventListeners() {
        // Search functionality
        const searchInput = document.getElementById('searchPayments');
        searchInput.addEventListener('input', (e) => {
            this.currentSearch = e.target.value.toLowerCase();
            this.filterPayments();
        });

        // Status filter
        const filterStatus = document.getElementById('filterStatus');
        filterStatus.addEventListener('change', (e) => {
            this.currentStatusFilter = e.target.value;
            this.filterPayments();
        });

        // Method filter
        const filterMethod = document.getElementById('filterMethod');
        filterMethod.addEventListener('change', (e) => {
            this.currentMethodFilter = e.target.value;
            this.filterPayments();
        });

        // Payment modal close
        const closePaymentModal = document.getElementById('closePaymentModal');
        closePaymentModal.addEventListener('click', () => {
            this.hidePaymentModal();
        });

        // Close payment modal when clicking outside
        const paymentModal = document.getElementById('paymentModal');
        paymentModal.addEventListener('click', (e) => {
            if (e.target === paymentModal) {
                this.hidePaymentModal();
            }
        });
    }

    async loadUserPayments() {
        try {
            const response = await fetch(`${API_BASE_URL}/user/${encodeURIComponent(USER_EMAIL)}`);

            if (!response.ok) {
                throw new Error('Failed to fetch payments');
            }

            this.payments = await response.json();
            this.filterPayments();
            this.updateStats();

        } catch (error) {
            this.showError('Failed to load payments. Please try again.');
            console.error('Error loading payments:', error);
        } finally {
            document.getElementById('loadingSpinner').classList.add('hidden');
        }
    }

    filterPayments() {
        this.filteredPayments = this.payments.filter(payment => {
            // Search filter
            const matchesSearch = payment.id.toString().includes(this.currentSearch) ||
                payment.paidAt.toString().includes(this.currentSearch) ||
                payment.additionalNote?.toLowerCase().includes(this.currentSearch);

            // Status filter
            const matchesStatus = this.currentStatusFilter === 'all' ||
                payment.status === this.currentStatusFilter;

            // Method filter
            const matchesMethod = this.currentMethodFilter === 'all' ||
                payment.paymentMethod === this.currentMethodFilter;

            return matchesSearch && matchesStatus && matchesMethod && !payment.deleteStatus;
        });

        this.renderPayments();
    }

    renderPayments() {
        const container = document.getElementById('paymentsContainer');
        const emptyState = document.getElementById('emptyState');

        if (this.filteredPayments.length === 0) {
            container.innerHTML = '';
            emptyState.classList.remove('hidden');
            return;
        }

        emptyState.classList.add('hidden');

        container.innerHTML = this.filteredPayments.map(payment => this.createPaymentCard(payment)).join('');
    }

    createPaymentCard(payment) {
        const statusConfig = PAYMENT_STATUS[payment.status] || PAYMENT_STATUS.PENDING;
        const methodConfig = PAYMENT_METHODS[payment.paymentMethod] || PAYMENT_METHODS.OTHER;

        const paymentDate = new Date(payment.createdAt || new Date()).toLocaleDateString('en-US', {
            year: 'numeric',
            month: 'short',
            day: 'numeric',
            hour: '2-digit',
            minute: '2-digit'
        });

        return `
            <div class="bg-netflix-dark-gray rounded-lg p-6 mb-4 hover:bg-netflix-dark-gray/80 transition cursor-pointer" 
                 onclick="paymentsManager.showPaymentDetails(${payment.id})">
                <div class="flex flex-col lg:flex-row justify-between items-start lg:items-center">
                    <div class="flex-1">
                        <div class="flex flex-col sm:flex-row sm:items-center gap-4 mb-3">
                            <div class="flex items-center gap-3">
                                <span class="text-2xl">${methodConfig.icon}</span>
                                <h4 class="text-xl font-bold">Payment #${payment.id.toString().padStart(3, '0')}</h4>
                            </div>
                            <div class="flex gap-2">
                                <span class="inline-block ${statusConfig.bgColor} ${statusConfig.color} text-xs px-3 py-1 rounded-full">
                                    ${statusConfig.icon} ${payment.status}
                                </span>
                                <span class="inline-block bg-gray-600 text-gray-300 text-xs px-3 py-1 rounded-full">
                                    ${methodConfig.icon} ${payment.paymentMethod.replace('_', ' ')}
                                </span>
                                <span class="inline-block bg-netflix-red/20 text-netflix-red text-xs px-3 py-1 rounded-full">
                                    ${payment.paymentType}
                                </span>
                            </div>
                        </div>
                        
                        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4 text-sm text-gray-300">
                            <div>
                                <span class="text-gray-400">Amount:</span>
                                <span class="ml-2 font-semibold text-netflix-red">LKR ${payment.paidAmount.toLocaleString()}.00</span>
                            </div>
                            <div>
                                <span class="text-gray-400">Booking ID:</span>
                                <span class="ml-2">#${payment.paidAt.toString().padStart(3, '0')}</span>
                            </div>
                            <div>
                                <span class="text-gray-400">Date:</span>
                                <span class="ml-2">${paymentDate}</span>
                            </div>
                            <div>
                                <span class="text-gray-400">Payment Method:</span>
                                <span class="ml-2 ${methodConfig.color}">${payment.paymentMethod.replace('_', ' ')}</span>
                            </div>
                            <div>
                                <span class="text-gray-400">Status:</span>
                                <span class="ml-2 ${statusConfig.color}">${payment.status}</span>
                            </div>
                            <div>
                                <span class="text-gray-400">Type:</span>
                                <span class="ml-2">${payment.paymentType}</span>
                            </div>
                        </div>
                        
                        ${payment.additionalNote ? `
                            <div class="mt-3">
                                <span class="text-gray-400 text-sm">Note:</span>
                                <span class="ml-2 text-gray-300 text-sm">${payment.additionalNote}</span>
                            </div>
                        ` : ''}
                    </div>
                    
                    <div class="mt-4 lg:mt-0 lg:ml-4">
                        <button onclick="event.stopPropagation(); paymentsManager.showPaymentDetails(${payment.id})" 
                            class="bg-blue-600 hover:bg-blue-700 px-4 py-2 rounded-lg text-sm font-semibold transition">
                            View Details
                        </button>
                    </div>
                </div>
            </div>
        `;
    }

    updateStats() {
        const completed = this.payments.filter(p => p.status === 'COMPLETED' && !p.deleteStatus).length;
        const pending = this.payments.filter(p => p.status === 'PENDING' && !p.deleteStatus).length;
        const totalAmount = this.payments
            .filter(p => !p.deleteStatus)
            .reduce((sum, payment) => sum + payment.paidAmount, 0);

        document.getElementById('totalPayments').textContent =
            this.payments.filter(p => !p.deleteStatus).length;
        document.getElementById('completedPayments').textContent = completed;
        document.getElementById('pendingPayments').textContent = pending;
        document.getElementById('totalAmount').textContent =
            `LKR ${totalAmount.toLocaleString()}.00`;
    }

    async showPaymentDetails(paymentId) {
        try {
            const response = await fetch(`${API_BASE_URL}/${paymentId}`);

            if (!response.ok) {
                throw new Error('Failed to fetch payment details');
            }

            const payment = await response.json();
            this.displayPaymentModal(payment);

        } catch (error) {
            this.showError('Failed to load payment details. Please try again.');
            console.error('Error loading payment details:', error);
        }
    }

    displayPaymentModal(payment) {
        const statusConfig = PAYMENT_STATUS[payment.status] || PAYMENT_STATUS.PENDING;
        const methodConfig = PAYMENT_METHODS[payment.paymentMethod] || PAYMENT_METHODS.OTHER;

        const createdAt = new Date(payment.createdAt).toLocaleDateString('en-US', {
            year: 'numeric',
            month: 'long',
            day: 'numeric',
            hour: '2-digit',
            minute: '2-digit',
            second: '2-digit'
        });

        const updatedAt = new Date(payment.updatedAt).toLocaleDateString('en-US', {
            year: 'numeric',
            month: 'long',
            day: 'numeric',
            hour: '2-digit',
            minute: '2-digit',
            second: '2-digit'
        });

        document.getElementById('paymentDetails').innerHTML = `
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <div class="space-y-4">
                    <div>
                        <label class="block text-sm font-medium text-gray-400">Payment ID</label>
                        <p class="text-lg font-semibold">#${payment.id.toString().padStart(3, '0')}</p>
                    </div>
                    <div>
                        <label class="block text-sm font-medium text-gray-400">Amount</label>
                        <p class="text-2xl font-bold text-netflix-red">LKR ${payment.paidAmount.toLocaleString()}.00</p>
                    </div>
                    <div>
                        <label class="block text-sm font-medium text-gray-400">Booking ID</label>
                        <p class="text-lg">#${payment.paidAt.toString().padStart(3, '0')}</p>
                    </div>
                    <div>
                        <label class="block text-sm font-medium text-gray-400">Payment Type</label>
                        <p class="text-lg">${payment.paymentType}</p>
                    </div>
                </div>
                
                <div class="space-y-4">
                    <div>
                        <label class="block text-sm font-medium text-gray-400">Status</label>
                        <p class="text-lg ${statusConfig.color}">${statusConfig.icon} ${payment.status}</p>
                    </div>
                    <div>
                        <label class="block text-sm font-medium text-gray-400">Payment Method</label>
                        <p class="text-lg ${methodConfig.color}">${methodConfig.icon} ${payment.paymentMethod.replace('_', ' ')}</p>
                    </div>
                    <div>
                        <label class="block text-sm font-medium text-gray-400">Paid By</label>
                        <p class="text-lg">${payment.paidBy}</p>
                    </div>
                    <div>
                        <label class="block text-sm font-medium text-gray-400">Delete Status</label>
                        <p class="text-lg">${payment.deleteStatus ? 'Deleted' : 'Active'}</p>
                    </div>
                </div>
            </div>
            
            ${payment.additionalNote ? `
                <div class="border-t border-gray-600 pt-4">
                    <label class="block text-sm font-medium text-gray-400 mb-2">Additional Note</label>
                    <p class="text-gray-300 bg-black/30 p-3 rounded-lg">${payment.additionalNote}</p>
                </div>
            ` : ''}
            
            <div class="border-t border-gray-600 pt-4">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-4 text-sm">
                    <div>
                        <label class="block text-sm font-medium text-gray-400">Created At</label>
                        <p class="text-gray-300">${createdAt}</p>
                    </div>
                    <div>
                        <label class="block text-sm font-medium text-gray-400">Updated At</label>
                        <p class="text-gray-300">${updatedAt}</p>
                    </div>
                </div>
            </div>
            
            <div class="border-t border-gray-600 pt-4 flex justify-end">
                <button onclick="paymentsManager.hidePaymentModal()" 
                    class="bg-netflix-red hover:bg-red-700 px-6 py-2 rounded-lg font-semibold transition">
                    Close
                </button>
            </div>
        `;

        document.getElementById('paymentModal').classList.remove('hidden');
    }

    hidePaymentModal() {
        document.getElementById('paymentModal').classList.add('hidden');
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

// Initialize the payments manager when the DOM is loaded
let paymentsManager;
document.addEventListener('DOMContentLoaded', () => {
    paymentsManager = new MyPaymentsManager();
});
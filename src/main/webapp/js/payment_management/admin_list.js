/**
 * Payment Management Admin Interface
 * Handles viewing, filtering, updating status, and deleting payments
 */
class PaymentManagement {
    constructor() {
        this.apiUrl = '/api/payments';
        this.payments = [];
        this.filteredPayments = [];
        this.currentPage = 1;
        this.itemsPerPage = 10;
        this.totalPages = 1;
        
        // Filter states
        this.searchQuery = '';
        this.statusFilter = 'ALL';
        this.methodFilter = 'ALL';
        this.typeFilter = 'ALL';
        
        // Selected payment for actions
        this.selectedPaymentId = null;
        
        // Initialize the application
        this.init();
    }
    
    /**
     * Initialize the application
     */
    init() {
        // Load payments when the page loads
        this.loadPayments();
        
        // Set up event listeners
        this.setupEventListeners();
    }
    
    /**
     * Set up all event listeners
     */
    setupEventListeners() {
        // Search input
        document.getElementById('searchInput').addEventListener('input', (e) => {
            this.searchQuery = e.target.value.toLowerCase();
            this.currentPage = 1;
            this.applyFilters();
        });
        
        // Status filter
        document.getElementById('statusFilter').addEventListener('change', (e) => {
            this.statusFilter = e.target.value;
            this.currentPage = 1;
            this.applyFilters();
        });
        
        // Method filter
        document.getElementById('methodFilter').addEventListener('change', (e) => {
            this.methodFilter = e.target.value;
            this.currentPage = 1;
            this.applyFilters();
        });
        
        // Type filter
        document.getElementById('typeFilter').addEventListener('change', (e) => {
            this.typeFilter = e.target.value;
            this.currentPage = 1;
            this.applyFilters();
        });
        
        // Pagination
        document.getElementById('prevPage').addEventListener('click', () => {
            if (this.currentPage > 1) {
                this.currentPage--;
                this.renderPayments();
            }
        });
        
        document.getElementById('nextPage').addEventListener('click', () => {
            if (this.currentPage < this.totalPages) {
                this.currentPage++;
                this.renderPayments();
            }
        });
        
        document.getElementById('prevPageMobile').addEventListener('click', () => {
            if (this.currentPage > 1) {
                this.currentPage--;
                this.renderPayments();
            }
        });
        
        document.getElementById('nextPageMobile').addEventListener('click', () => {
            if (this.currentPage < this.totalPages) {
                this.currentPage++;
                this.renderPayments();
            }
        });
        
        // Update Status Modal
        document.getElementById('closeUpdateModal').addEventListener('click', this.hideUpdateModal.bind(this));
        document.getElementById('cancelUpdateBtn').addEventListener('click', this.hideUpdateModal.bind(this));
        
        document.getElementById('updateStatusForm').addEventListener('submit', (e) => {
            e.preventDefault();
            this.updatePaymentStatus();
        });
        
        // Delete Modal
        document.getElementById('closeDeleteModal').addEventListener('click', this.hideDeleteModal.bind(this));
        document.getElementById('cancelDeleteBtn').addEventListener('click', this.hideDeleteModal.bind(this));
        
        document.getElementById('confirmDeleteBtn').addEventListener('click', () => {
            if (this.selectedPaymentId) {
                this.deletePayment(this.selectedPaymentId);
            }
        });
        
        // Close modals when clicking outside
        document.getElementById('updateStatusModal').addEventListener('click', (e) => {
            if (e.target === document.getElementById('updateStatusModal')) {
                this.hideUpdateModal();
            }
        });
        
        document.getElementById('deleteModal').addEventListener('click', (e) => {
            if (e.target === document.getElementById('deleteModal')) {
                this.hideDeleteModal();
            }
        });
    }
    
    /**
     * Load all payments from the API
     */
    loadPayments() {
        fetch(this.apiUrl)
            .then(response => {
                if (!response.ok) {
                    throw new Error('Failed to fetch payments');
                }
                return response.json();
            })
            .then(data => {
                this.payments = data;
                this.applyFilters();
            })
            .catch(error => {
                console.error('Error loading payments:', error);
                this.showTableError('Failed to load payments. Please try again later.');
                this.showToast('error', 'Failed to load payments');
            });
    }
    
    /**
     * Apply filters to payments
     */
    applyFilters() {
        this.filteredPayments = this.payments.filter(payment => {
            // Search filter
            const matchesSearch = this.searchQuery === '' || 
                payment.id.toString().includes(this.searchQuery) || 
                (payment.paidBy && payment.paidBy.toLowerCase().includes(this.searchQuery));
            
            // Status filter
            const matchesStatus = this.statusFilter === 'ALL' || payment.status === this.statusFilter;
            
            // Method filter
            const matchesMethod = this.methodFilter === 'ALL' || payment.paymentMethod === this.methodFilter;
            
            // Type filter
            const matchesType = this.typeFilter === 'ALL' || payment.paymentType === this.typeFilter;
            
            return matchesSearch && matchesStatus && matchesMethod && matchesType;
        });
        
        this.totalPages = Math.max(1, Math.ceil(this.filteredPayments.length / this.itemsPerPage));
        
        // Ensure current page is valid
        if (this.currentPage > this.totalPages) {
            this.currentPage = this.totalPages;
        }
        
        this.renderPayments();
    }
    
    /**
     * Render payments to the table
     */
    renderPayments() {
        const tableBody = document.getElementById('paymentsTableBody');
        
        // Clear the table
        tableBody.innerHTML = '';
        
        if (this.filteredPayments.length === 0) {
            tableBody.innerHTML = `
                <tr>
                    <td colspan="8" class="px-6 py-4 text-center text-gray-500">No payments found</td>
                </tr>
            `;
            
            // Update pagination info
            document.getElementById('startItem').textContent = '0';
            document.getElementById('endItem').textContent = '0';
            document.getElementById('totalItems').textContent = '0';
            
            this.renderPagination();
            return;
        }
        
        // Calculate start and end indices for current page
        const startIndex = (this.currentPage - 1) * this.itemsPerPage;
        const endIndex = Math.min(startIndex + this.itemsPerPage, this.filteredPayments.length);
        
        // Update pagination info
        document.getElementById('startItem').textContent = startIndex + 1;
        document.getElementById('endItem').textContent = endIndex;
        document.getElementById('totalItems').textContent = this.filteredPayments.length;
        
        // Add each payment to the table
        for (let i = startIndex; i < endIndex; i++) {
            const payment = this.filteredPayments[i];
            const row = document.createElement('tr');
            row.className = 'hover:bg-gray-50';
            
            // Format date from timestamp
            const date = payment.paidAt ? new Date(payment.paidAt) : null;
            const formattedDate = date ? date.toLocaleDateString() + ' ' + date.toLocaleTimeString() : 'N/A';
            
            // Status badge class
            let statusClass = '';
            let statusIcon = '';
            
            switch (payment.status) {
                case 'COMPLETED':
                    statusClass = 'bg-green-100 text-green-800';
                    statusIcon = '<i class="fas fa-check-circle mr-1"></i>';
                    break;
                case 'PENDING':
                    statusClass = 'bg-yellow-100 text-yellow-800';
                    statusIcon = '<i class="fas fa-clock mr-1"></i>';
                    break;
                case 'FAILED':
                    statusClass = 'bg-red-100 text-red-800';
                    statusIcon = '<i class="fas fa-times-circle mr-1"></i>';
                    break;
                case 'REFUNDED':
                    statusClass = 'bg-blue-100 text-blue-800';
                    statusIcon = '<i class="fas fa-undo mr-1"></i>';
                    break;
                default:
                    statusClass = 'bg-gray-100 text-gray-800';
                    statusIcon = '<i class="fas fa-question-circle mr-1"></i>';
            }
            
            row.innerHTML = `
                <td class="px-6 py-4 whitespace-nowrap">
                    <div class="text-sm font-medium text-gray-900">#${payment.id}</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                    <div class="text-sm font-medium text-gray-900">$${payment.paidAmount ? payment.paidAmount.toFixed(2) : '0.00'}</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                    <div class="text-sm text-gray-900">${payment.paidBy || 'Anonymous'}</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                    <div class="text-sm text-gray-900">${payment.paymentType || 'N/A'}</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                    <div class="text-sm text-gray-900">${this.formatPaymentMethod(payment.paymentMethod)}</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                    <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full ${statusClass}">
                        ${statusIcon}${payment.status}
                    </span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                    <div class="text-sm text-gray-900">${formattedDate}</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-right text-sm font-medium">
                    <button class="text-primary hover:text-primary-dark mr-3 update-status-btn" data-id="${payment.id}" data-status="${payment.status}">
                        <i class="fas fa-edit"></i> Status
                    </button>
                    <button class="text-danger hover:text-red-600 delete-btn" data-id="${payment.id}">
                        <i class="fas fa-trash-alt"></i> Delete
                    </button>
                </td>
            `;
            
            tableBody.appendChild(row);
        }
        
        // Add event listeners to action buttons
        document.querySelectorAll('.update-status-btn').forEach(button => {
            button.addEventListener('click', () => {
                const id = button.getAttribute('data-id');
                const status = button.getAttribute('data-status');
                this.showUpdateModal(id, status);
            });
        });
        
        document.querySelectorAll('.delete-btn').forEach(button => {
            button.addEventListener('click', () => {
                const id = button.getAttribute('data-id');
                this.showDeleteModal(id);
            });
        });
        
        // Render pagination
        this.renderPagination();
    }
    
    /**
     * Format payment method for display
     */
    formatPaymentMethod(method) {
        if (!method) return 'N/A';
        
        switch (method) {
            case 'CARD':
                return '<i class="fas fa-credit-card mr-1"></i> Card';
            case 'BANK_TRANSFER':
                return '<i class="fas fa-university mr-1"></i> Bank Transfer';
            case 'CASH':
                return '<i class="fas fa-money-bill-wave mr-1"></i> Cash';
            case 'OTHER':
                return '<i class="fas fa-wallet mr-1"></i> Other';
            default:
                return method;
        }
    }
    
    /**
     * Render pagination controls
     */
    renderPagination() {
        const pageNumbers = document.getElementById('pageNumbers');
        pageNumbers.innerHTML = '';
        
        // Determine range of page numbers to show
        let startPage = Math.max(1, this.currentPage - 2);
        let endPage = Math.min(this.totalPages, startPage + 4);
        
        // Adjust start page if end page is maxed out
        if (endPage === this.totalPages) {
            startPage = Math.max(1, endPage - 4);
        }
        
        // Add page number buttons
        for (let i = startPage; i <= endPage; i++) {
            const pageButton = document.createElement('button');
            pageButton.className = `relative inline-flex items-center px-4 py-2 border ${
                i === this.currentPage 
                    ? 'bg-primary text-white border-primary z-10' 
                    : 'bg-white text-gray-500 border-gray-300 hover:bg-gray-50'
            }`;
            pageButton.textContent = i;
            
            pageButton.addEventListener('click', () => {
                this.currentPage = i;
                this.renderPayments();
            });
            
            pageNumbers.appendChild(pageButton);
        }
        
        // Disable/enable prev/next buttons
        document.getElementById('prevPage').disabled = this.currentPage === 1;
        document.getElementById('nextPage').disabled = this.currentPage === this.totalPages;
        document.getElementById('prevPageMobile').disabled = this.currentPage === 1;
        document.getElementById('nextPageMobile').disabled = this.currentPage === this.totalPages;
        
        // Update button styles based on disabled state
        document.getElementById('prevPage').classList.toggle('opacity-50', this.currentPage === 1);
        document.getElementById('nextPage').classList.toggle('opacity-50', this.currentPage === this.totalPages);
        document.getElementById('prevPageMobile').classList.toggle('opacity-50', this.currentPage === 1);
        document.getElementById('nextPageMobile').classList.toggle('opacity-50', this.currentPage === this.totalPages);
    }
    
    /**
     * Show error message in the table
     */
    showTableError(message) {
        const tableBody = document.getElementById('paymentsTableBody');
        tableBody.innerHTML = `
            <tr>
                <td colspan="8" class="px-6 py-4 text-center text-red-500">${message}</td>
            </tr>
        `;
    }
    
    /**
     * Show update status modal
     */
    showUpdateModal(id, status) {
        this.selectedPaymentId = id;
        document.getElementById('updatePaymentId').value = id;
        document.getElementById('currentStatus').textContent = status;
        document.getElementById('newStatus').value = status;
        document.getElementById('updateStatusModal').classList.remove('hidden');
    }
    
    /**
     * Hide update status modal
     */
    hideUpdateModal() {
        document.getElementById('updateStatusModal').classList.add('hidden');
        this.selectedPaymentId = null;
    }
    
    /**
     * Show delete confirmation modal
     */
    showDeleteModal(id) {
        this.selectedPaymentId = id;
        document.getElementById('deleteModal').classList.remove('hidden');
    }
    
    /**
     * Hide delete confirmation modal
     */
    hideDeleteModal() {
        document.getElementById('deleteModal').classList.add('hidden');
        this.selectedPaymentId = null;
    }
    
    /**
     * Update payment status
     */
    updatePaymentStatus() {
        const paymentId = document.getElementById('updatePaymentId').value;
        const newStatus = document.getElementById('newStatus').value;
        
        // Create update request with only status
        const updateData = {
            status: newStatus
        };
        
        fetch(`${this.apiUrl}/${paymentId}`, {
            method: 'PUT',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(updateData)
        })
        .then(response => {
            if (!response.ok) {
                throw new Error('Failed to update payment status');
            }
            return response.json();
        })
        .then(() => {
            this.hideUpdateModal();
            this.showToast('success', 'Payment status updated successfully');
            this.loadPayments(); // Reload payments after successful update
        })
        .catch(error => {
            console.error('Error updating payment status:', error);
            this.showToast('error', 'Failed to update payment status');
        });
    }
    
    /**
     * Delete payment
     */
    deletePayment(id) {
        fetch(`${this.apiUrl}/${id}`, {
            method: 'DELETE'
        })
        .then(response => {
            if (!response.ok) {
                throw new Error('Failed to delete payment');
            }
            this.hideDeleteModal();
            this.showToast('success', 'Payment deleted successfully');
            this.loadPayments(); // Reload payments after successful delete
        })
        .catch(error => {
            console.error('Error deleting payment:', error);
            this.showToast('error', 'Failed to delete payment');
            this.hideDeleteModal();
        });
    }
    
    /**
     * Show toast notification
     */
    showToast(type, message) {
        const toast = document.getElementById('toast');
        const toastIcon = document.getElementById('toastIcon');
        const toastMessage = document.getElementById('toastMessage');
        
        // Set toast type
        toast.className = 'fixed bottom-4 right-4 px-4 py-2 rounded-lg shadow-lg transform transition-transform duration-300';
        
        switch (type) {
            case 'success':
                toast.classList.add('bg-green-500', 'text-white');
                toastIcon.className = 'fas fa-check-circle mr-2';
                break;
            case 'error':
                toast.classList.add('bg-red-500', 'text-white');
                toastIcon.className = 'fas fa-exclamation-circle mr-2';
                break;
            case 'warning':
                toast.classList.add('bg-yellow-500', 'text-white');
                toastIcon.className = 'fas fa-exclamation-triangle mr-2';
                break;
            default:
                toast.classList.add('bg-blue-500', 'text-white');
                toastIcon.className = 'fas fa-info-circle mr-2';
        }
        
        // Set message
        toastMessage.textContent = message;
        
        // Show toast
        toast.classList.remove('translate-y-full');
        
        // Hide toast after 3 seconds
        setTimeout(() => {
            toast.classList.add('translate-y-full');
        }, 3000);
    }
}

// Initialize the application when the DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    new PaymentManagement();
});
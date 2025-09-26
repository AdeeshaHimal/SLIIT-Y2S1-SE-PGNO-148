/**
 * Order Management - Admin View
 * Handles displaying, editing, and deleting orders
 */
class OrderManagement {
    constructor() {
        // State
        this.orders = [];
        this.filteredOrders = [];
        this.currentOrderId = null;
        this.isProcessing = false;
        
        // DOM Elements - Main UI
        this.ordersTableBody = document.getElementById('ordersTableBody');
        this.loadingRow = document.getElementById('loadingRow');
        this.searchInput = document.getElementById('searchInput');
        this.statusFilter = document.getElementById('statusFilter');
        
        // DOM Elements - Edit Modal
        this.editModal = document.getElementById('editModal');
        this.closeEditModal = document.getElementById('closeEditModal');
        this.editOrderForm = document.getElementById('editOrderForm');
        this.editOrderId = document.getElementById('editOrderId');
        this.editUserEmail = document.getElementById('editUserEmail');
        this.editContactName = document.getElementById('editContactName');
        this.editContactNumber = document.getElementById('editContactNumber');
        this.editDeliveryMethod = document.getElementById('editDeliveryMethod');
        this.editOrderStatus = document.getElementById('editOrderStatus');
        this.editTotalBill = document.getElementById('editTotalBill');
        this.editAddress = document.getElementById('editAddress');
        this.orderItemsList = document.getElementById('orderItemsList');
        this.cancelEditBtn = document.getElementById('cancelEditBtn');
        
        // DOM Elements - Error Messages
        this.emailError = document.getElementById('emailError');
        this.nameError = document.getElementById('nameError');
        this.phoneError = document.getElementById('phoneError');
        this.addressError = document.getElementById('addressError');
        this.editOrderError = document.getElementById('editOrderError');
        
        // DOM Elements - Delete Modal
        this.deleteModal = document.getElementById('deleteModal');
        this.closeDeleteModal = document.getElementById('closeDeleteModal');
        this.cancelDeleteBtn = document.getElementById('cancelDeleteBtn');
        this.confirmDeleteBtn = document.getElementById('confirmDeleteBtn');
        
        // DOM Elements - Notifications
        this.loadingOverlay = document.getElementById('loadingOverlay');
        this.toast = document.getElementById('toast');
        this.toastIcon = document.getElementById('toastIcon');
        this.toastMessage = document.getElementById('toastMessage');
        
        // Initialize
        this.init();
    }
    
    /**
     * Initialize the application
     */
    init() {
        this.loadOrders();
        this.setupEventListeners();
    }
    
    /**
     * Set up event listeners
     */
    setupEventListeners() {
        // Search and filter
        this.searchInput.addEventListener('input', () => this.filterOrders());
        this.statusFilter.addEventListener('change', () => this.filterOrders());
        
        // Edit modal
        this.closeEditModal.addEventListener('click', () => this.closeModal('edit'));
        this.cancelEditBtn.addEventListener('click', () => this.closeModal('edit'));
        this.editOrderForm.addEventListener('submit', (e) => {
            e.preventDefault();
            this.validateAndSubmitOrder();
        });
        
        // Input validation
        this.editUserEmail.addEventListener('input', () => this.validateField(this.editUserEmail, this.emailError, this.validateEmail));
        this.editContactName.addEventListener('input', () => this.validateField(this.editContactName, this.nameError, this.validateName));
        this.editContactNumber.addEventListener('input', () => this.validateField(this.editContactNumber, this.phoneError, this.validatePhone));
        this.editAddress.addEventListener('input', () => this.validateField(this.editAddress, this.addressError, this.validateAddress));
        
        // Delete modal
        this.closeDeleteModal.addEventListener('click', () => this.closeModal('delete'));
        this.cancelDeleteBtn.addEventListener('click', () => this.closeModal('delete'));
        this.confirmDeleteBtn.addEventListener('click', () => this.deleteOrder());
    }
    
    /**
     * Load all orders from the API
     */
    loadOrders() {
        fetch('/api/orders')
            .then(response => {
                if (!response.ok) {
                    throw new Error('Failed to fetch orders');
                }
                return response.json();
            })
            .then(data => {
                this.orders = data;
                this.filteredOrders = [...this.orders];
                this.renderOrders();
            })
            .catch(error => {
                console.error('Error loading orders:', error);
                this.showToast('Error loading orders', 'error');
                this.showEmptyState('Failed to load orders. Please try again.');
            });
    }
    
    /**
     * Render orders in the table
     */
    renderOrders() {
        // Remove loading row
        if (this.loadingRow) {
            this.loadingRow.remove();
            this.loadingRow = null;
        }
        
        if (this.filteredOrders.length === 0) {
            this.showEmptyState('No orders found');
            return;
        }
        
        this.ordersTableBody.innerHTML = '';
        
        this.filteredOrders.forEach(order => {
            const row = document.createElement('tr');
            row.className = 'hover:bg-gray-100';
            
            // Format date
            const orderDate = new Date(order.createdAt);
            const formattedDate = orderDate.toLocaleDateString() + ' ' + orderDate.toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' });
            
            // Status badge class
            let statusClass = 'bg-gray-200 text-gray-800';
            if (order.orderStatus === 'PENDING') statusClass = 'bg-yellow-200 text-yellow-800';
            if (order.orderStatus === 'PROCESSING') statusClass = 'bg-blue-200 text-blue-800';
            if (order.orderStatus === 'COMPLETED') statusClass = 'bg-green-200 text-green-800';
            if (order.orderStatus === 'CANCELLED') statusClass = 'bg-red-200 text-red-800';
            
            row.innerHTML = `
                <td class="px-6 py-4 whitespace-nowrap">#${order.id}</td>
                <td class="px-6 py-4">
                    <div class="font-medium">${order.contactName}</div>
                    <div class="text-sm text-gray-600">${order.userEmail}</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">${formattedDate}</td>
                <td class="px-6 py-4 whitespace-nowrap">$${order.totalBill.toFixed(2)}</td>
                <td class="px-6 py-4 whitespace-nowrap">
                    <span class="px-2 py-1 text-xs rounded-full ${statusClass}">${order.orderStatus}</span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                    <button class="edit-btn text-blue-600 hover:text-blue-800 mr-3" data-id="${order.id}">
                        <i class="fas fa-edit"></i>
                    </button>
                    <button class="delete-btn text-red-600 hover:text-red-800" data-id="${order.id}">
                        <i class="fas fa-trash-alt"></i>
                    </button>
                </td>
            `;
            
            this.ordersTableBody.appendChild(row);
            
            // Add event listeners to buttons
            row.querySelector('.edit-btn').addEventListener('click', (e) => {
                const orderId = parseInt(e.currentTarget.getAttribute('data-id'));
                this.openEditModal(orderId);
            });
            
            row.querySelector('.delete-btn').addEventListener('click', (e) => {
                const orderId = parseInt(e.currentTarget.getAttribute('data-id'));
                this.openDeleteModal(orderId);
            });
        });
    }
    
    /**
     * Show empty state in the table
     */
    showEmptyState(message) {
        this.ordersTableBody.innerHTML = `
            <tr>
                <td colspan="6" class="px-6 py-12 text-center">
                    <i class="fas fa-box-open text-gray-400 text-4xl mb-4"></i>
                    <p class="text-gray-600">${message}</p>
                </td>
            </tr>
        `;
    }
    
    /**
     * Filter orders based on search input and status filter
     */
    filterOrders() {
        const searchTerm = this.searchInput.value.toLowerCase();
        const statusFilter = this.statusFilter.value;
        
        this.filteredOrders = this.orders.filter(order => {
            // Search term filter
            const matchesSearch = !searchTerm || 
                order.id.toString().includes(searchTerm) || 
                order.userEmail.toLowerCase().includes(searchTerm) || 
                order.contactName.toLowerCase().includes(searchTerm);
            
            // Status filter
            const matchesStatus = statusFilter === 'ALL' || order.orderStatus === statusFilter;
            
            return matchesSearch && matchesStatus;
        });
        
        this.renderOrders();
    }
    
    /**
     * Open the edit modal for an order
     */
    openEditModal(orderId) {
        this.showLoadingOverlay(true);
        
        fetch(`/api/orders/${orderId}`)
            .then(response => {
                if (!response.ok) {
                    throw new Error('Failed to fetch order details');
                }
                return response.json();
            })
            .then(order => {
                this.currentOrderId = order.id;
                
                // Populate form fields
                this.editOrderId.value = order.id;
                this.editUserEmail.value = order.userEmail;
                this.editContactName.value = order.contactName;
                this.editContactNumber.value = order.contactNumber;
                this.editDeliveryMethod.value = order.deliveryMethod;
                this.editOrderStatus.value = order.orderStatus;
                this.editTotalBill.value = order.totalBill;
                this.editAddress.value = order.address;
                
                // Populate order items
                this.renderOrderItems(order.items);
                
                // Reset validation errors
                this.hideAllErrors();
                
                // Show modal
                this.editModal.classList.remove('hidden');
                this.showLoadingOverlay(false);
            })
            .catch(error => {
                console.error('Error fetching order details:', error);
                this.showToast('Error fetching order details', 'error');
                this.showLoadingOverlay(false);
            });
    }
    
    /**
     * Render order items in the edit modal
     */
    renderOrderItems(items) {
        this.orderItemsList.innerHTML = '';
        
        if (!items || items.length === 0) {
            this.orderItemsList.innerHTML = '<p class="text-gray-600">No items in this order</p>';
            return;
        }
        
        items.forEach(item => {
            const itemElement = document.createElement('div');
            itemElement.className = 'flex items-center justify-between bg-gray-100 p-2 rounded';
            
            // Use a placeholder image if imageUrl is not available
            const imageUrl = item.foodImageUrl || 'https://via.placeholder.com/40x40?text=Food';
            
            itemElement.innerHTML = `
                <div class="flex items-center">
                    <img src="${imageUrl}" alt="${item.foodName}" class="w-10 h-10 object-cover rounded mr-2">
                    <div>
                        <div class="font-medium">${item.foodName}</div>
                        <div class="text-xs text-gray-600">$${item.unitPrice.toFixed(2)} x ${item.quantity}</div>
                    </div>
                </div>
                <div class="font-semibold">$${(item.unitPrice * item.quantity).toFixed(2)}</div>
            `;
            
            this.orderItemsList.appendChild(itemElement);
        });
    }
    
    /**
     * Open the delete confirmation modal
     */
    openDeleteModal(orderId) {
        this.currentOrderId = orderId;
        this.deleteModal.classList.remove('hidden');
    }
    
    /**
     * Close a modal by type
     */
    closeModal(type) {
        if (type === 'edit') {
            this.editModal.classList.add('hidden');
        } else if (type === 'delete') {
            this.deleteModal.classList.add('hidden');
        }
        this.currentOrderId = null;
    }
    
    /**
     * Hide all error messages
     */
    hideAllErrors() {
        this.emailError.classList.add('hidden');
        this.nameError.classList.add('hidden');
        this.phoneError.classList.add('hidden');
        this.addressError.classList.add('hidden');
        this.editOrderError.classList.add('hidden');
    }
    
    /**
     * Validate a field using the provided validation function
     */
    validateField(field, errorElement, validationFn) {
        const isValid = validationFn(field.value);
        if (isValid) {
            errorElement.classList.add('hidden');
            field.classList.remove('border-red-500');
        } else {
            errorElement.classList.remove('hidden');
            field.classList.add('border-red-500');
        }
        return isValid;
    }
    
    /**
     * Validate email
     */
    validateEmail(email) {
        return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email);
    }
    
    /**
     * Validate name (letters and spaces only)
     */
    validateName(name) {
        return /^[A-Za-z\s]{2,}$/.test(name);
    }
    
    /**
     * Validate phone number
     */
    validatePhone(phone) {
        return /^[0-9]{10,15}$/.test(phone);
    }
    
    /**
     * Validate address (min 10 characters)
     */
    validateAddress(address) {
        return address && address.trim().length >= 10;
    }
    
    /**
     * Validate all fields and submit order if valid
     */
    validateAndSubmitOrder() {
        if (this.isProcessing) return;
        
        // Validate all fields
        const isEmailValid = this.validateField(this.editUserEmail, this.emailError, this.validateEmail);
        const isNameValid = this.validateField(this.editContactName, this.nameError, this.validateName);
        const isPhoneValid = this.validateField(this.editContactNumber, this.phoneError, this.validatePhone);
        const isAddressValid = this.validateField(this.editAddress, this.addressError, this.validateAddress);
        
        if (!isEmailValid || !isNameValid || !isPhoneValid || !isAddressValid) {
            return;
        }
        
        // Update order
        this.updateOrder();
    }
    
    /**
     * Update an order
     */
    updateOrder() {
        this.isProcessing = true;
        this.showLoadingOverlay(true);
        
        const orderId = this.currentOrderId;
        
        // Prepare order data
        const orderData = {
            userEmail: this.editUserEmail.value,
            contactName: this.editContactName.value,
            contactNumber: this.editContactNumber.value,
            deliveryMethod: this.editDeliveryMethod.value,
            orderStatus: this.editOrderStatus.value,
            address: this.editAddress.value
        };
        
        // Send update request
        fetch(`/api/orders/${orderId}`, {
            method: 'PUT',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(orderData)
        })
        .then(response => {
            if (!response.ok) {
                throw new Error('Failed to update order');
            }
            return response.json();
        })
        .then(data => {
            // Update order in the list
            const index = this.orders.findIndex(order => order.id === orderId);
            if (index !== -1) {
                this.orders[index] = { ...this.orders[index], ...orderData };
            }
            
            // Refresh filtered orders
            this.filterOrders();
            
            // Close modal
            this.closeModal('edit');
            
            // Show success message
            this.showToast('Order updated successfully', 'success');
            
            this.isProcessing = false;
            this.showLoadingOverlay(false);
        })
        .catch(error => {
            console.error('Error updating order:', error);
            this.editOrderError.classList.remove('hidden');
            this.isProcessing = false;
            this.showLoadingOverlay(false);
        });
    }
    
    /**
     * Delete an order
     */
    deleteOrder() {
        if (!this.currentOrderId) return;
        
        this.isProcessing = true;
        this.showLoadingOverlay(true);
        
        fetch(`/api/orders/${this.currentOrderId}`, {
            method: 'DELETE'
        })
        .then(response => {
            if (!response.ok) {
                throw new Error('Failed to delete order');
            }
            
            // Remove order from the list
            this.orders = this.orders.filter(order => order.id !== this.currentOrderId);
            
            // Refresh filtered orders
            this.filterOrders();
            
            // Close modal
            this.closeModal('delete');
            
            // Show success message
            this.showToast('Order deleted successfully', 'success');
            
            this.isProcessing = false;
            this.showLoadingOverlay(false);
        })
        .catch(error => {
            console.error('Error deleting order:', error);
            this.showToast('Error deleting order', 'error');
            this.isProcessing = false;
            this.showLoadingOverlay(false);
        });
    }
    
    /**
     * Show/hide loading overlay
     */
    showLoadingOverlay(show) {
        if (show) {
            this.loadingOverlay.classList.remove('hidden');
        } else {
            this.loadingOverlay.classList.add('hidden');
        }
    }
    
    /**
     * Show toast notification
     */
    showToast(message, type = 'info') {
        // Set icon and color based on type
        let iconClass = 'fas fa-info-circle text-blue-500';
        let bgColor = 'bg-blue-100 text-blue-800';
        
        if (type === 'success') {
            iconClass = 'fas fa-check-circle text-green-500';
            bgColor = 'bg-green-100 text-green-800';
        } else if (type === 'error') {
            iconClass = 'fas fa-exclamation-circle text-red-500';
            bgColor = 'bg-red-100 text-red-800';
        }
        
        // Set toast content
        this.toastIcon.className = iconClass;
        this.toastMessage.textContent = message;
        this.toast.className = `fixed bottom-4 right-4 px-4 py-2 rounded-lg shadow-lg transform transition-transform duration-300 z-50 ${bgColor}`;
        
        // Show toast
        setTimeout(() => {
            this.toast.classList.remove('translate-y-20');
        }, 100);
        
        // Hide toast after 3 seconds
        setTimeout(() => {
            this.toast.classList.add('translate-y-20');
        }, 3000);
    }
}

// Initialize the application when the DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    new OrderManagement();
});
class MyOrders {
    constructor() {
        // User email - in a real app, this would come from authentication
        this.userEmail = 'user@example.com';
        
        // DOM elements
        this.ordersTableBody = document.getElementById('ordersTableBody');
        this.loadingRow = document.getElementById('loadingRow');
        this.emptyState = document.getElementById('emptyState');
        
        // Modals
        this.orderDetailsModal = document.getElementById('orderDetailsModal');
        this.deleteModal = document.getElementById('deleteModal');
        this.loadingOverlay = document.getElementById('loadingOverlay');
        
        // Order details elements
        this.detailsOrderId = document.getElementById('detailsOrderId');
        this.detailsDate = document.getElementById('detailsDate');
        this.detailsStatus = document.getElementById('detailsStatus');
        this.detailsTotal = document.getElementById('detailsTotal');
        this.detailsAddress = document.getElementById('detailsAddress');
        this.detailsContact = document.getElementById('detailsContact');
        this.detailsDeliveryMethod = document.getElementById('detailsDeliveryMethod');
        this.detailsOrderItems = document.getElementById('detailsOrderItems');
        this.cancelOrderSection = document.getElementById('cancelOrderSection');
        this.cancelOrderBtn = document.getElementById('cancelOrderBtn');
        
        // Delete modal elements
        this.closeDeleteModal = document.getElementById('closeDeleteModal');
        this.cancelDeleteBtn = document.getElementById('cancelDeleteBtn');
        this.confirmDeleteBtn = document.getElementById('confirmDeleteBtn');
        
        // Toast
        this.toast = document.getElementById('toast');
        this.toastIcon = document.getElementById('toastIcon');
        this.toastMessage = document.getElementById('toastMessage');
        
        // Current order being viewed/deleted
        this.currentOrderId = null;
        
        // Initialize
        this.init();
    }
    
    init() {
        // Load orders
        this.loadOrders();
        
        // Set up event listeners
        document.getElementById('closeDetailsModal').addEventListener('click', () => this.closeModal(this.orderDetailsModal));
        this.closeDeleteModal.addEventListener('click', () => this.closeModal(this.deleteModal));
        this.cancelDeleteBtn.addEventListener('click', () => this.closeModal(this.deleteModal));
        this.confirmDeleteBtn.addEventListener('click', () => this.deleteOrder());
        this.cancelOrderBtn.addEventListener('click', () => this.cancelOrder());
    }
    
    async loadOrders() {
        try {
            const response = await fetch(`/api/orders/user/${this.userEmail}`);
            if (!response.ok) throw new Error('Failed to load orders');
            
            const orders = await response.json();
            
            // Hide loading row
            this.loadingRow.classList.add('hidden');
            
            if (orders.length === 0) {
                this.emptyState.classList.remove('hidden');
            } else {
                this.renderOrders(orders);
            }
        } catch (error) {
            console.error('Error loading orders:', error);
            this.showToast('Error loading orders. Please try again.', 'error');
        }
    }
    
    renderOrders(orders) {
        this.ordersTableBody.innerHTML = '';
        
        orders.forEach(order => {
            const row = document.createElement('tr');
            row.className = 'hover:bg-gray-800 transition';
            
            // Format date
            const orderDate = new Date(order.createdAt);
            const formattedDate = orderDate.toLocaleDateString() + ' ' + orderDate.toLocaleTimeString([], {hour: '2-digit', minute:'2-digit'});
            
            // Status badge class
            let statusClass = 'bg-gray-600';
            if (order.orderStatus === 'PENDING') statusClass = 'bg-yellow-600';
            else if (order.orderStatus === 'CONFIRMED') statusClass = 'bg-blue-600';
            else if (order.orderStatus === 'PREPARING') statusClass = 'bg-purple-600';
            else if (order.orderStatus === 'OUT_FOR_DELIVERY') statusClass = 'bg-indigo-600';
            else if (order.orderStatus === 'DELIVERED') statusClass = 'bg-green-600';
            else if (order.orderStatus === 'CANCELLED') statusClass = 'bg-red-600';
            
            row.innerHTML = `
                <td class="px-6 py-4 whitespace-nowrap">
                    <div class="text-sm">#${order.id}</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                    <div class="text-sm">${formattedDate}</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                    <div class="text-sm">$${order.totalBill.toFixed(2)}</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                    <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full ${statusClass}">
                        ${order.orderStatus.replace(/_/g, ' ')}
                    </span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                    <button class="text-netflix-red hover:text-red-400 mr-3 view-btn" data-id="${order.id}">
                        <i class="fas fa-eye"></i> View
                    </button>
                    ${order.orderStatus === 'PENDING' ? `
                        <button class="text-red-500 hover:text-red-400 delete-btn" data-id="${order.id}">
                            <i class="fas fa-trash"></i> Delete
                        </button>
                    ` : ''}
                </td>
            `;
            
            this.ordersTableBody.appendChild(row);
            
            // Add event listeners to buttons
            const viewBtn = row.querySelector('.view-btn');
            viewBtn.addEventListener('click', () => this.openOrderDetails(order.id));
            
            const deleteBtn = row.querySelector('.delete-btn');
            if (deleteBtn) {
                deleteBtn.addEventListener('click', () => this.openDeleteModal(order.id));
            }
        });
    }
    
    async openOrderDetails(orderId) {
        this.currentOrderId = orderId;
        this.showLoadingOverlay(true);
        
        try {
            const response = await fetch(`/api/orders/${orderId}`);
            if (!response.ok) throw new Error('Failed to load order details');
            
            const order = await response.json();
            
            // Populate order details
            this.detailsOrderId.textContent = `#${order.id}`;
            
            const orderDate = new Date(order.createdAt);
            this.detailsDate.textContent = orderDate.toLocaleDateString() + ' ' + orderDate.toLocaleTimeString([], {hour: '2-digit', minute:'2-digit'});
            
            this.detailsStatus.textContent = order.orderStatus.replace(/_/g, ' ');
            this.detailsTotal.textContent = `$${order.totalBill.toFixed(2)}`;
            this.detailsAddress.textContent = order.address;
            this.detailsContact.textContent = `${order.contactName} • ${order.contactNumber}`;
            this.detailsDeliveryMethod.textContent = order.deliveryMethod;
            
            // Render order items
            this.renderOrderItems(order.items);
            
            // Show cancel button only if order is PENDING
            if (order.orderStatus === 'PENDING') {
                this.cancelOrderSection.classList.remove('hidden');
            } else {
                this.cancelOrderSection.classList.add('hidden');
            }
            
            // Show modal
            this.orderDetailsModal.classList.remove('hidden');
            
        } catch (error) {
            console.error('Error loading order details:', error);
            this.showToast('Error loading order details. Please try again.', 'error');
        } finally {
            this.showLoadingOverlay(false);
        }
    }
    
    renderOrderItems(items) {
        this.detailsOrderItems.innerHTML = '';
        
        items.forEach(item => {
            const itemElement = document.createElement('div');
            itemElement.className = 'flex items-center justify-between p-2 border border-gray-700 rounded';
            
            itemElement.innerHTML = `
                <div class="flex items-center">
                    <img src="${item.foodImageUrl}" alt="${item.foodName}" class="w-12 h-12 object-cover rounded mr-3">
                    <div>
                        <p class="font-medium">${item.foodName}</p>
                        <p class="text-sm text-gray-400">$${item.unitPrice.toFixed(2)} x ${item.quantity}</p>
                    </div>
                </div>
                <div class="font-medium">
                    $${(item.unitPrice * item.quantity).toFixed(2)}
                </div>
            `;
            
            this.detailsOrderItems.appendChild(itemElement);
        });
    }
    
    openDeleteModal(orderId) {
        this.currentOrderId = orderId;
        this.deleteModal.classList.remove('hidden');
    }
    
    closeModal(modal) {
        modal.classList.add('hidden');
    }
    
    async cancelOrder() {
        if (!this.currentOrderId) return;
        
        this.showLoadingOverlay(true);
        
        try {
            // Get the current order
            const response = await fetch(`/api/orders/${this.currentOrderId}`);
            if (!response.ok) throw new Error('Failed to load order');
            
            const order = await response.json();
            
            // Update the order status to CANCELLED
            order.orderStatus = 'CANCELLED';
            
            // Send the update request
            const updateResponse = await fetch(`/api/orders/${this.currentOrderId}`, {
                method: 'PUT',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify(order)
            });
            
            if (!updateResponse.ok) throw new Error('Failed to cancel order');
            
            // Close the modal
            this.closeModal(this.orderDetailsModal);
            
            // Show success message
            this.showToast('Order cancelled successfully', 'success');
            
            // Reload orders
            this.loadOrders();
            
        } catch (error) {
            console.error('Error cancelling order:', error);
            this.showToast('Error cancelling order. Please try again.', 'error');
        } finally {
            this.showLoadingOverlay(false);
        }
    }
    
    async deleteOrder() {
        if (!this.currentOrderId) return;
        
        this.showLoadingOverlay(true);
        
        try {
            const response = await fetch(`/api/orders/${this.currentOrderId}`, {
                method: 'DELETE'
            });
            
            if (!response.ok) throw new Error('Failed to delete order');
            
            // Close the modal
            this.closeModal(this.deleteModal);
            
            // Show success message
            this.showToast('Order deleted successfully', 'success');
            
            // Reload orders
            this.loadOrders();
            
        } catch (error) {
            console.error('Error deleting order:', error);
            this.showToast('Error deleting order. Please try again.', 'error');
        } finally {
            this.showLoadingOverlay(false);
        }
    }
    
    showLoadingOverlay(show) {
        if (show) {
            this.loadingOverlay.classList.remove('hidden');
            this.loadingOverlay.classList.add('flex');
        } else {
            this.loadingOverlay.classList.add('hidden');
            this.loadingOverlay.classList.remove('flex');
        }
    }
    
    showToast(message, type = 'info') {
        // Set icon and background color based on type
        if (type === 'success') {
            this.toastIcon.className = 'fas fa-check-circle text-green-500 mr-2';
            this.toast.className = 'fixed bottom-4 right-4 px-4 py-2 bg-green-900 text-white rounded-lg shadow-lg transform transition-transform duration-300 z-50';
        } else if (type === 'error') {
            this.toastIcon.className = 'fas fa-exclamation-circle text-red-500 mr-2';
            this.toast.className = 'fixed bottom-4 right-4 px-4 py-2 bg-red-900 text-white rounded-lg shadow-lg transform transition-transform duration-300 z-50';
        } else {
            this.toastIcon.className = 'fas fa-info-circle text-blue-500 mr-2';
            this.toast.className = 'fixed bottom-4 right-4 px-4 py-2 bg-blue-900 text-white rounded-lg shadow-lg transform transition-transform duration-300 z-50';
        }
        
        // Set message
        this.toastMessage.textContent = message;
        
        // Show toast
        this.toast.classList.remove('translate-y-20');
        
        // Hide toast after 3 seconds
        setTimeout(() => {
            this.toast.classList.add('translate-y-20');
        }, 3000);
    }
}

// Initialize when DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    new MyOrders();
});
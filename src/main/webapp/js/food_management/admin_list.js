/**
 * Food Management Admin Interface
 * Handles CRUD operations for food items using Fetch API
 */
class FoodManagement {
    constructor() {
        this.apiUrl = '/api/foods';
        this.foods = [];
        this.currentSort = 'name';
        this.currentSearch = '';
        this.foodToDelete = null;
        
        // Initialize the application
        this.init();
    }
    
    /**
     * Initialize the application
     */
    init() {
        // Load foods when the page loads
        this.loadFoods();
        
        // Set up event listeners
        this.setupEventListeners();
    }
    
    /**
     * Set up all event listeners
     */
    setupEventListeners() {
        // Add food button
        document.getElementById('addFoodBtn').addEventListener('click', () => {
            this.showModal('Add New Food');
        });
        
        // Close modal buttons
        document.getElementById('closeModal').addEventListener('click', this.hideModal.bind(this));
        document.getElementById('cancelBtn').addEventListener('click', this.hideModal.bind(this));
        
        // Close delete modal buttons
        document.getElementById('closeDeleteModal').addEventListener('click', this.hideDeleteModal.bind(this));
        document.getElementById('cancelDeleteBtn').addEventListener('click', this.hideDeleteModal.bind(this));
        
        // Confirm delete button
        document.getElementById('confirmDeleteBtn').addEventListener('click', () => {
            if (this.foodToDelete) {
                this.deleteFood(this.foodToDelete);
            }
        });
        
        // Form submission
        document.getElementById('foodForm').addEventListener('submit', (e) => {
            e.preventDefault();
            this.saveFood();
        });
        
        // Search input
        document.getElementById('searchInput').addEventListener('input', (e) => {
            this.currentSearch = e.target.value.toLowerCase();
            this.filterFoods();
        });
        
        // Sort select
        document.getElementById('sortBy').addEventListener('change', (e) => {
            this.currentSort = e.target.value;
            this.sortFoods();
            this.renderFoods();
        });
        
        // Close modals when clicking outside
        document.getElementById('foodModal').addEventListener('click', (e) => {
            if (e.target === document.getElementById('foodModal')) {
                this.hideModal();
            }
        });
        
        document.getElementById('deleteModal').addEventListener('click', (e) => {
            if (e.target === document.getElementById('deleteModal')) {
                this.hideDeleteModal();
            }
        });
    }
    
    /**
     * Load all foods from the API
     */
    loadFoods() {
        fetch(this.apiUrl)
            .then(response => {
                if (!response.ok) {
                    throw new Error('Failed to fetch foods');
                }
                return response.json();
            })
            .then(data => {
                this.foods = data;
                this.sortFoods();
                this.renderFoods();
            })
            .catch(error => {
                console.error('Error loading foods:', error);
                this.showTableError('Failed to load foods. Please try again later.');
            });
    }
    
    /**
     * Render foods to the table
     */
    renderFoods() {
        const tableBody = document.getElementById('foodTableBody');
        
        // Clear the table
        tableBody.innerHTML = '';
        
        if (this.foods.length === 0) {
            tableBody.innerHTML = `
                <tr>
                    <td colspan="5" class="px-6 py-4 text-center text-gray-500">No foods found</td>
                </tr>
            `;
            return;
        }
        
        // Add each food to the table
        this.foods.forEach(food => {
            const row = document.createElement('tr');
            row.className = 'hover:bg-gray-50';
            
            row.innerHTML = `
                <td class="px-6 py-4 whitespace-nowrap">
                    <div class="flex items-center">
                        <div class="h-16 w-16 flex-shrink-0">
                            <img class="h-16 w-16 rounded-md object-cover" 
                                 src="${food.imageUrl || 'https://via.placeholder.com/150?text=No+Image'}" 
                                 alt="${food.name}">
                        </div>
                    </div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                    <div class="text-sm font-medium text-gray-900">${food.name}</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap">
                    <div class="text-sm text-gray-900">$${food.price.toFixed(2)}</div>
                </td>
                <td class="px-6 py-4">
                    <div class="text-sm text-gray-900 max-w-xs truncate">${food.description || 'No description'}</div>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-right text-sm font-medium">
                    <button class="text-blue-600 hover:text-blue-900 mr-3 edit-btn" data-id="${food.id}">
                        <i class="fas fa-edit"></i> Edit
                    </button>
                    <button class="text-red-600 hover:text-red-900 delete-btn" data-id="${food.id}">
                        <i class="fas fa-trash-alt"></i> Delete
                    </button>
                </td>
            `;
            
            tableBody.appendChild(row);
        });
        
        // Add event listeners to edit and delete buttons
        document.querySelectorAll('.edit-btn').forEach(button => {
            button.addEventListener('click', () => {
                const id = button.getAttribute('data-id');
                this.editFood(id);
            });
        });
        
        document.querySelectorAll('.delete-btn').forEach(button => {
            button.addEventListener('click', () => {
                const id = button.getAttribute('data-id');
                this.confirmDelete(id);
            });
        });
    }
    
    /**
     * Show error message in the table
     */
    showTableError(message) {
        const tableBody = document.getElementById('foodTableBody');
        tableBody.innerHTML = `
            <tr>
                <td colspan="5" class="px-6 py-4 text-center text-red-500">${message}</td>
            </tr>
        `;
    }
    
    /**
     * Filter foods based on search input
     */
    filterFoods() {
        if (!this.currentSearch) {
            this.loadFoods(); // Reload all foods if search is empty
            return;
        }
        
        const filtered = this.foods.filter(food => 
            food.name.toLowerCase().includes(this.currentSearch) || 
            (food.description && food.description.toLowerCase().includes(this.currentSearch))
        );
        
        this.foods = filtered;
        this.renderFoods();
    }
    
    /**
     * Sort foods based on selected sort option
     */
    sortFoods() {
        switch (this.currentSort) {
            case 'name':
                this.foods.sort((a, b) => a.name.localeCompare(b.name));
                break;
            case 'price_asc':
                this.foods.sort((a, b) => a.price - b.price);
                break;
            case 'price_desc':
                this.foods.sort((a, b) => b.price - a.price);
                break;
            default:
                this.foods.sort((a, b) => a.name.localeCompare(b.name));
        }
    }
    
    /**
     * Show the modal for adding or editing a food
     */
    showModal(title, food = null) {
        // Set modal title
        document.getElementById('modalTitle').textContent = title;
        
        // Clear previous form data and errors
        this.clearFormErrors();
        
        const form = document.getElementById('foodForm');
        form.reset();
        
        // If editing, populate form with food data
        if (food) {
            document.getElementById('foodId').value = food.id;
            document.getElementById('name').value = food.name;
            document.getElementById('price').value = food.price;
            document.getElementById('description').value = food.description || '';
            document.getElementById('imageUrl').value = food.imageUrl || '';
        } else {
            document.getElementById('foodId').value = '';
        }
        
        // Show the modal
        document.getElementById('foodModal').classList.remove('hidden');
    }
    
    /**
     * Hide the modal
     */
    hideModal() {
        document.getElementById('foodModal').classList.add('hidden');
    }
    
    /**
     * Show delete confirmation modal
     */
    confirmDelete(id) {
        this.foodToDelete = id;
        document.getElementById('deleteModal').classList.remove('hidden');
    }
    
    /**
     * Hide delete confirmation modal
     */
    hideDeleteModal() {
        document.getElementById('deleteModal').classList.add('hidden');
        this.foodToDelete = null;
    }
    
    /**
     * Clear form validation errors
     */
    clearFormErrors() {
        const errorElements = document.querySelectorAll('[id$="Error"]');
        errorElements.forEach(element => {
            element.classList.add('hidden');
            element.textContent = '';
        });
    }
    
    /**
     * Show form validation error
     */
    showFormError(field, message) {
        const errorElement = document.getElementById(`${field}Error`);
        errorElement.textContent = message;
        errorElement.classList.remove('hidden');
    }
    
    /**
     * Validate form input
     */
    validateForm() {
        let isValid = true;
        this.clearFormErrors();
        
        // Validate name (required, 2-50 characters)
        const name = document.getElementById('name').value.trim();
        if (!name) {
            this.showFormError('name', 'Name is required');
            isValid = false;
        } else if (name.length < 2 || name.length > 50) {
            this.showFormError('name', 'Name must be between 2 and 50 characters');
            isValid = false;
        }
        
        // Validate price (required, positive number)
        const price = document.getElementById('price').value;
        if (!price) {
            this.showFormError('price', 'Price is required');
            isValid = false;
        } else if (isNaN(price) || parseFloat(price) < 0) {
            this.showFormError('price', 'Price must be a positive number');
            isValid = false;
        }
        
        // Validate description (optional, max 500 characters)
        const description = document.getElementById('description').value.trim();
        if (description && description.length > 500) {
            this.showFormError('description', 'Description must be less than 500 characters');
            isValid = false;
        }
        
        // Validate image URL (optional, valid URL format)
        const imageUrl = document.getElementById('imageUrl').value.trim();
        if (imageUrl) {
            const urlRegex = /^(https?:\/\/)?([\da-z.-]+)\.([a-z.]{2,6})([/\w .-]*)*\/?$/;
            if (!urlRegex.test(imageUrl)) {
                this.showFormError('imageUrl', 'Please enter a valid URL');
                isValid = false;
            }
        }
        
        return isValid;
    }
    
    /**
     * Save food (create or update)
     */
    saveFood() {
        if (!this.validateForm()) {
            return;
        }
        
        const foodId = document.getElementById('foodId').value;
        const isEdit = !!foodId;
        
        const foodData = {
            name: document.getElementById('name').value.trim(),
            price: parseFloat(document.getElementById('price').value),
            description: document.getElementById('description').value.trim(),
            imageUrl: document.getElementById('imageUrl').value.trim()
        };
        
        const url = isEdit ? `${this.apiUrl}/${foodId}` : this.apiUrl;
        const method = isEdit ? 'PUT' : 'POST';
        
        fetch(url, {
            method: method,
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify(foodData)
        })
        .then(response => {
            if (!response.ok) {
                throw new Error(`Failed to ${isEdit ? 'update' : 'create'} food`);
            }
            return response.json();
        })
        .then(() => {
            this.hideModal();
            this.loadFoods(); // Reload foods after successful save
        })
        .catch(error => {
            console.error(`Error ${isEdit ? 'updating' : 'creating'} food:`, error);
            alert(`Failed to ${isEdit ? 'update' : 'create'} food. Please try again.`);
        });
    }
    
    /**
     * Edit food - fetch food details and show edit modal
     */
    editFood(id) {
        fetch(`${this.apiUrl}/${id}`)
            .then(response => {
                if (!response.ok) {
                    throw new Error('Failed to fetch food details');
                }
                return response.json();
            })
            .then(food => {
                this.showModal('Edit Food', food);
            })
            .catch(error => {
                console.error('Error fetching food details:', error);
                alert('Failed to load food details. Please try again.');
            });
    }
    
    /**
     * Delete food
     */
    deleteFood(id) {
        fetch(`${this.apiUrl}/${id}`, {
            method: 'DELETE'
        })
        .then(response => {
            if (!response.ok) {
                throw new Error('Failed to delete food');
            }
            this.hideDeleteModal();
            this.loadFoods(); // Reload foods after successful delete
        })
        .catch(error => {
            console.error('Error deleting food:', error);
            alert('Failed to delete food. Please try again.');
            this.hideDeleteModal();
        });
    }
}

// Initialize the application when the DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    new FoodManagement();
});
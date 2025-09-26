/**
 * Food Management - User View
 * Handles displaying food items and cart functionality using localStorage
 */
class FoodManagement {
  constructor() {
    // State
    this.foods = [];
    this.filteredFoods = [];
    this.cart = {
      userEmail: "user@user.com",
      items: [],
    };
    this.currentFoodId = null;
    this.quantity = 1;
    this.isProcessing = false;

    // DOM Elements
    this.foodsGrid = document.getElementById("foodsGrid");
    this.loadingState = document.getElementById("loadingState");
    this.searchInput = document.getElementById("searchInput");
    this.priceFilter = document.getElementById("priceFilter");
    this.cartButton = document.getElementById("cartButton");
    this.cartSidebar = document.getElementById("cartSidebar");
    this.closeCart = document.getElementById("closeCart");
    this.cartItems = document.getElementById("cartItems");
    this.emptyCart = document.getElementById("emptyCart");
    this.cartTotal = document.getElementById("cartTotal");
    this.totalAmount = document.getElementById("totalAmount");
    this.cartCount = document.getElementById("cartCount");
    this.checkoutBtn = document.getElementById("checkoutBtn");
    this.foodModal = document.getElementById("foodModal");
    this.closeModal = document.getElementById("closeModal");
    this.modalTitle = document.getElementById("modalTitle");
    this.modalContent = document.getElementById("modalContent");
    this.decreaseQuantity = document.getElementById("decreaseQuantity");
    this.increaseQuantity = document.getElementById("increaseQuantity");
    this.quantityInput = document.getElementById("quantityInput");
    this.addToCartBtn = document.getElementById("addToCartBtn");
    this.toast = document.getElementById("toast");

    // Checkout Modal Elements
    this.checkoutModal = document.getElementById("checkoutModal");
    this.closeCheckoutModal = document.getElementById("closeCheckoutModal");
    this.orderForm = document.getElementById("orderForm");
    this.address = document.getElementById("address");
    this.contactName = document.getElementById("contactName");
    this.contactNumber = document.getElementById("contactNumber");
    this.deliveryMethod = document.getElementById("deliveryMethod");
    this.modalTotalAmount = document.getElementById("modalTotalAmount");
    this.placeOrderBtn = document.getElementById("placeOrderBtn");
    this.loadingOverlay = document.getElementById("loadingOverlay");

    // Error Elements
    this.addressError = document.getElementById("addressError");
    this.contactNameError = document.getElementById("contactNameError");
    this.contactNumberError = document.getElementById("contactNumberError");
    this.orderError = document.getElementById("orderError");

    // Initialize
    this.init();
  }

  /**
   * Initialize the application
   */
  init() {
    this.loadFoods();
    this.loadCartFromStorage();
    this.setupEventListeners();
  }

  /**
   * Set up event listeners
   */
  setupEventListeners() {
    // Search and filter
    this.searchInput.addEventListener("input", () => this.filterFoods());
    this.priceFilter.addEventListener("change", () => this.filterFoods());

    // Cart sidebar
    this.cartButton.addEventListener("click", () => this.toggleCart());
    this.closeCart.addEventListener("click", () => this.toggleCart());

    // Modal
    this.closeModal.addEventListener("click", () => this.closeDetailModal());

    // Quantity controls
    this.decreaseQuantity.addEventListener("click", () =>
      this.changeQuantity(-1)
    );
    this.increaseQuantity.addEventListener("click", () =>
      this.changeQuantity(1)
    );

    // Add to cart
    this.addToCartBtn.addEventListener("click", () => this.addToCart());

    // Checkout
    this.checkoutBtn.addEventListener("click", () => this.openCheckoutModal());
    this.closeCheckoutModal.addEventListener("click", () =>
      this.closeCheckoutModal()
    );

    // Order form submission
    this.orderForm.addEventListener("submit", (e) => {
      e.preventDefault();
      this.validateAndSubmitOrder();
    });

    // Input validation
    this.address.addEventListener("input", () =>
      this.validateField(this.address, this.addressError, this.validateAddress)
    );
    this.contactName.addEventListener("input", () =>
      this.validateField(
        this.contactName,
        this.contactNameError,
        this.validateName
      )
    );
    this.contactNumber.addEventListener("input", () =>
      this.validateField(
        this.contactNumber,
        this.contactNumberError,
        this.validatePhone
      )
    );
  }

  /**
   * Load all foods from the API
   */
  loadFoods() {
    this.showLoading(true);

    fetch("/api/foods")
      .then((response) => {
        if (!response.ok) {
          throw new Error("Failed to fetch foods");
        }
        return response.json();
      })
      .then((data) => {
        this.foods = data;
        this.filteredFoods = [...this.foods];
        this.renderFoods();
        this.showLoading(false);
      })
      .catch((error) => {
        console.error("Error loading foods:", error);
        this.showToast("Error loading foods", "error");
        this.showLoading(false);
      });
  }

  /**
   * Load cart from localStorage
   */
  loadCartFromStorage() {
    const savedCart = localStorage.getItem("foodCart");
    if (savedCart) {
      try {
        this.cart = JSON.parse(savedCart);
        // Ensure cart has items array
        if (!this.cart.items) {
          this.cart.items = [];
        }
      } catch (e) {
        console.error("Error parsing cart from localStorage:", e);
        this.cart = { userEmail: "user@example.com", items: [] };
      }
    } else {
      this.cart = { userEmail: "user@example.com", items: [] };
    }

    this.updateCartUI();
  }

  /**
   * Save cart to localStorage
   */
  saveCartToStorage() {
    localStorage.setItem("foodCart", JSON.stringify(this.cart));
  }

  /**
   * Render foods in the grid
   */
  renderFoods() {
    // Clear loading state
    this.loadingState.remove();

    if (this.filteredFoods.length === 0) {
      this.foodsGrid.innerHTML = `
                <div class="col-span-full py-12 text-center">
                    <i class="fas fa-utensils text-gray-500 text-4xl mb-4"></i>
                    <p class="text-gray-400">No food items found</p>
                </div>
            `;
      return;
    }

    this.foodsGrid.innerHTML = "";

    this.filteredFoods.forEach((food) => {
      const foodCard = document.createElement("div");
      foodCard.className =
        "bg-netflix-dark-gray rounded-lg overflow-hidden shadow-lg transition transform hover:scale-105";

      // Use a placeholder image if imageUrl is not available
      const imageUrl =
        food.imageUrl || "https://via.placeholder.com/300x200?text=Food+Image";

      foodCard.innerHTML = `
                <div class="relative h-48 overflow-hidden">
                    <img src="${imageUrl}" alt="${
        food.name
      }" class="w-full h-full object-cover">
                </div>
                <div class="p-4">
                    <h3 class="text-lg font-semibold mb-2">${food.name}</h3>
                    <p class="text-gray-300 mb-2 line-clamp-2 h-12 overflow-hidden">${
                      food.description || "No description available"
                    }</p>
                    <div class="flex justify-between items-center mt-4">
                        <span class="text-netflix-red font-bold">$${food.price.toFixed(
                          2
                        )}</span>
                        <button class="view-details-btn bg-gray-700 hover:bg-gray-600 text-white px-3 py-1 rounded-lg text-sm" data-id="${
                          food.id
                        }">
                            View Details
                        </button>
                    </div>
                </div>
            `;

      this.foodsGrid.appendChild(foodCard);

      // Add event listener to the view details button
      foodCard
        .querySelector(".view-details-btn")
        .addEventListener("click", (e) => {
          const foodId = parseInt(e.target.getAttribute("data-id"));
          this.openDetailModal(foodId);
        });
    });
  }

  /**
   * Filter foods based on search input and price filter
   */
  filterFoods() {
    const searchTerm = this.searchInput.value.toLowerCase();
    const priceFilter = this.priceFilter.value;

    this.filteredFoods = this.foods.filter((food) => {
      // Search term filter
      const matchesSearch =
        !searchTerm ||
        food.name.toLowerCase().includes(searchTerm) ||
        (food.description &&
          food.description.toLowerCase().includes(searchTerm));

      // Price filter
      let matchesPrice = true;
      if (priceFilter === "low") {
        matchesPrice = food.price < 5;
      } else if (priceFilter === "medium") {
        matchesPrice = food.price >= 5 && food.price <= 10;
      } else if (priceFilter === "high") {
        matchesPrice = food.price > 10;
      }

      return matchesSearch && matchesPrice;
    });

    this.renderFoods();
  }

  /**
   * Open the food detail modal
   */
  openDetailModal(foodId) {
    const food = this.foods.find((f) => f.id === foodId);
    if (!food) return;

    this.currentFoodId = foodId;
    this.quantity = 1;
    this.quantityInput.value = 1;

    this.modalTitle.textContent = food.name;

    // Use a placeholder image if imageUrl is not available
    const imageUrl =
      food.imageUrl || "https://via.placeholder.com/300x200?text=Food+Image";

    this.modalContent.innerHTML = `
            <div class="mb-4">
                <img src="${imageUrl}" alt="${
      food.name
    }" class="w-full h-48 object-cover rounded-lg">
            </div>
            <div class="mb-4">
                <p class="text-gray-300">${
                  food.description || "No description available"
                }</p>
            </div>
            <div class="text-xl font-bold text-netflix-red">
                $${food.price.toFixed(2)}
            </div>
        `;

    this.foodModal.classList.remove("hidden");
  }

  /**
   * Close the food detail modal
   */
  closeDetailModal() {
    this.foodModal.classList.add("hidden");
    this.currentFoodId = null;
  }

  /**
   * Change the quantity in the modal
   */
  changeQuantity(change) {
    this.quantity = Math.max(1, Math.min(10, this.quantity + change));
    this.quantityInput.value = this.quantity;
  }

  /**
   * Add the current food to cart
   */
  addToCart() {
    if (!this.currentFoodId) return;

    const food = this.foods.find((f) => f.id === this.currentFoodId);
    if (!food) return;

    // Check if item already exists in cart
    const existingItemIndex = this.cart.items.findIndex(
      (item) => item.foodId === this.currentFoodId
    );

    if (existingItemIndex !== -1) {
      // Update quantity if item already exists
      this.cart.items[existingItemIndex].quantity += this.quantity;
    } else {
      // Add new item to cart
      const newItem = {
        id: Date.now(), // Generate a unique ID
        foodId: food.id,
        foodName: food.name,
        foodPrice: food.price,
        foodImageUrl: food.imageUrl,
        quantity: this.quantity,
      };

      this.cart.items.push(newItem);
    }

    // Save cart to localStorage
    this.saveCartToStorage();

    // Update UI
    this.updateCartUI();
    this.closeDetailModal();
    this.showToast(`${food.name} added to cart`, "success");
  }

  /**
   * Toggle the cart sidebar
   */
  toggleCart() {
    this.cartSidebar.classList.toggle("translate-x-full");
  }

  /**
   * Update the cart UI
   */
  updateCartUI() {
    // Update cart count
    const itemCount = this.cart.items ? this.cart.items.length : 0;
    this.cartCount.textContent = itemCount;

    // Show/hide empty cart message
    if (!this.cart.items || this.cart.items.length === 0) {
      this.emptyCart.classList.remove("hidden");
      this.cartTotal.classList.add("hidden");
      this.cartItems.innerHTML = "";
      return;
    }

    this.emptyCart.classList.add("hidden");
    this.cartTotal.classList.remove("hidden");

    // Render cart items
    this.cartItems.innerHTML = "";
    let total = 0;

    this.cart.items.forEach((item) => {
      const itemTotal = item.foodPrice * item.quantity;
      total += itemTotal;

      const cartItem = document.createElement("div");
      cartItem.className = "flex items-start border-b border-gray-700 pb-4";

      // Use a placeholder image if imageUrl is not available
      const imageUrl =
        item.foodImageUrl || "https://via.placeholder.com/60x60?text=Food";

      cartItem.innerHTML = `
                <img src="${imageUrl}" alt="${
        item.foodName
      }" class="w-16 h-16 object-cover rounded-lg mr-3">
                <div class="flex-1">
                    <h4 class="font-medium">${item.foodName}</h4>
                    <div class="flex justify-between items-center mt-1">
                        <span class="text-sm text-gray-400">$${item.foodPrice.toFixed(
                          2
                        )} x ${item.quantity}</span>
                        <span class="font-semibold">$${itemTotal.toFixed(
                          2
                        )}</span>
                    </div>
                    <div class="flex items-center mt-2">
                        <button class="update-quantity-btn bg-gray-700 hover:bg-gray-600 text-white text-xs px-2 py-1 rounded-lg mr-2" data-id="${
                          item.id
                        }" data-action="decrease">
                            <i class="fas fa-minus"></i>
                        </button>
                        <span class="text-sm">${item.quantity}</span>
                        <button class="update-quantity-btn bg-gray-700 hover:bg-gray-600 text-white text-xs px-2 py-1 rounded-lg ml-2" data-id="${
                          item.id
                        }" data-action="increase">
                            <i class="fas fa-plus"></i>
                        </button>
                        <button class="remove-item-btn text-red-500 hover:text-red-400 text-xs ml-auto" data-id="${
                          item.id
                        }">
                            <i class="fas fa-trash-alt"></i>
                        </button>
                    </div>
                </div>
            `;

      this.cartItems.appendChild(cartItem);

      // Add event listeners to cart item buttons
      cartItem
        .querySelector(".remove-item-btn")
        .addEventListener("click", (e) => {
          const itemId = parseInt(
            e.target.closest(".remove-item-btn").getAttribute("data-id")
          );
          this.removeCartItem(itemId);
        });

      cartItem.querySelectorAll(".update-quantity-btn").forEach((btn) => {
        btn.addEventListener("click", (e) => {
          const itemId = parseInt(
            e.target.closest(".update-quantity-btn").getAttribute("data-id")
          );
          const action = e.target
            .closest(".update-quantity-btn")
            .getAttribute("data-action");
          const change = action === "increase" ? 1 : -1;

          // Find the item
          const itemIndex = this.cart.items.findIndex(
            (item) => item.id === itemId
          );
          if (itemIndex !== -1) {
            const newQuantity = this.cart.items[itemIndex].quantity + change;
            this.updateCartItemQuantity(itemId, newQuantity);
          }
        });
      });
    });

    // Update total
    this.totalAmount.textContent = `$${total.toFixed(2)}`;
  }

  /**
   * Update cart item quantity
   */
  updateCartItemQuantity(itemId, newQuantity) {
    // Don't allow quantity less than 1
    if (newQuantity < 1) return;

    // Find the item
    const itemIndex = this.cart.items.findIndex((item) => item.id === itemId);
    if (itemIndex === -1) return;

    // Update quantity
    this.cart.items[itemIndex].quantity = newQuantity;

    // Save cart to localStorage
    this.saveCartToStorage();

    // Update UI
    this.updateCartUI();
  }

  /**
   * Remove item from cart
   */
  removeCartItem(itemId) {
    // Remove item from cart
    this.cart.items = this.cart.items.filter((item) => item.id !== itemId);

    // Save cart to localStorage
    this.saveCartToStorage();

    // Update UI
    this.updateCartUI();
    this.showToast("Item removed from cart", "success");
  }

  /**
   * Open the checkout modal
   */
  openCheckoutModal() {
    if (this.cart.items.length === 0) {
      this.showToast("Your cart is empty", "error");
      return;
    }

    // Calculate total
    let total = 0;
    this.cart.items.forEach((item) => {
      total += item.foodPrice * item.quantity;
    });

    // Update modal total
    this.modalTotalAmount.textContent = `$${total.toFixed(2)}`;

    // Reset form
    this.orderForm.reset();
    this.hideAllErrors();

    // Show modal
    this.checkoutModal.classList.remove("hidden");
    this.toggleCart();
  }

  /**
   * Close the checkout modal
   */
  closeCheckoutModal() {
    this.checkoutModal.classList.add("hidden");
  }

  /**
   * Hide all error messages
   */
  hideAllErrors() {
    this.addressError.classList.add("hidden");
    this.contactNameError.classList.add("hidden");
    this.contactNumberError.classList.add("hidden");
    this.orderError.classList.add("hidden");
  }

  /**
   * Validate a field using the provided validation function
   */
  validateField(field, errorElement, validationFn) {
    const isValid = validationFn(field.value);
    if (isValid) {
      errorElement.classList.add("hidden");
      field.classList.remove("border-red-500");
    } else {
      errorElement.classList.remove("hidden");
      field.classList.add("border-red-500");
    }
    return isValid;
  }

  /**
   * Validate address (min 10 characters)
   */
  validateAddress(address) {
    return address && address.trim().length >= 10;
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
   * Validate all fields and submit order if valid
   */
  validateAndSubmitOrder() {
    if (this.isProcessing) return;

    // Validate all fields
    const isAddressValid = this.validateField(
      this.address,
      this.addressError,
      this.validateAddress
    );
    const isNameValid = this.validateField(
      this.contactName,
      this.contactNameError,
      this.validateName
    );
    const isPhoneValid = this.validateField(
      this.contactNumber,
      this.contactNumberError,
      this.validatePhone
    );

    if (!isAddressValid || !isNameValid || !isPhoneValid) {
      return;
    }

    // Create order
    this.createOrder();
  }

  /**
   * Create order
   */
  createOrder() {
    this.isProcessing = true;
    this.showLoadingOverlay(true);

    // Prepare order items
    const orderItems = this.cart.items.map((item) => ({
      foodId: item.foodId,
      quantity: item.quantity,
    }));

    // Calculate total bill
    let totalBill = 0;
    this.cart.items.forEach((item) => {
      totalBill += item.foodPrice * item.quantity;
    });

    // Create order request
    const orderRequest = {
      userEmail: this.cart.userEmail,
      address: this.address.value,
      contactName: this.contactName.value,
      contactNumber: this.contactNumber.value,
      deliveryMethod: this.deliveryMethod.value,
      items: orderItems,
    };

    // Send order request
    fetch("/api/orders", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
      },
      body: JSON.stringify(orderRequest),
    })
      .then((response) => {
        if (!response.ok) {
          throw new Error("Failed to create order");
        }
        return response.json();
      })
      .then((data) => {
        // Clear cart
        this.cart.items = [];
        this.saveCartToStorage();
        this.updateCartUI();

       

        // Show success message
        this.showToast("Order placed successfully!", "success");

        // Redirect to payment page
        window.location.href = `/create-payment?type=ORDER&paidAt=${data.id}&totalAmount=${totalBill}`;
      })
      .catch((error) => {
        console.error("Error creating order:", error);
        this.orderError.classList.remove("hidden");
        this.showLoadingOverlay(false);
        this.isProcessing = false;
      });
  }

  /**
   * Show/hide loading overlay
   */
  showLoadingOverlay(show) {
    if (show) {
      this.loadingOverlay.classList.remove("hidden");
    } else {
      this.loadingOverlay.classList.add("hidden");
    }
  }

  /**
   * Proceed to checkout
   */
  checkout() {
    this.openCheckoutModal();
  }

  /**
   * Show/hide loading state
   */
  showLoading(show) {
    if (show) {
      this.loadingState.classList.remove("hidden");
    } else {
      this.loadingState.classList.add("hidden");
    }
  }

  /**
   * Show toast notification
   */
  showToast(message, type = "success") {
    const toast = this.toast;
    const toastMessage = document.getElementById("toastMessage");
    const toastIcon = document.getElementById("toastIcon");

    // Set message and styling based on type
    toastMessage.textContent = message;

    if (type === "success") {
      toast.className =
        "fixed bottom-4 right-4 px-4 py-2 rounded-lg shadow-lg bg-green-500 text-white transform transition-transform duration-300 z-50";
      toastIcon.className = "fas fa-check-circle mr-2";
    } else {
      toast.className =
        "fixed bottom-4 right-4 px-4 py-2 rounded-lg shadow-lg bg-red-500 text-white transform transition-transform duration-300 z-50";
      toastIcon.className = "fas fa-exclamation-circle mr-2";
    }

    // Show toast
    toast.classList.remove("translate-y-20");

    // Hide toast after 3 seconds
    setTimeout(() => {
      toast.classList.add("translate-y-20");
    }, 3000);
  }
  closeCheckoutModal() {
    this.checkoutModal.classList.add("hidden");
  }
}

// Initialize food management when DOM is loaded
document.addEventListener("DOMContentLoaded", () => {
  new FoodManagement();
});

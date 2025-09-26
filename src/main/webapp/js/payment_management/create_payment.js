// Constants
const USER_EMAIL = 'user@user.com';
const API_BASE_URL = '/api/payments';

// Payment enums (matching backend)
const PaymentType = {
    BOOKING: 'BOOKING'
};

const PaymentMethod = {
    CARD: 'CARD',
    BANK_TRANSFER: 'BANK_TRANSFER',
    CASH: 'CASH',
    OTHER: 'OTHER'
};

const PaymentStatus = {
    PENDING: 'PENDING',
    COMPLETED: 'COMPLETED',
    FAILED: 'FAILED',
    REFUNDED: 'REFUNDED'
};

class PaymentManager {
    constructor() {
        this.paymentData = this.extractPaymentDataFromURL();
        this.initializeApp();
    }

    extractPaymentDataFromURL() {
        const urlParams = new URLSearchParams(window.location.search);

        return {
            type: urlParams.get('type') || 'booking',
            paidAt: parseInt(urlParams.get('paidAt')) || null,
            totalAmount: parseFloat(urlParams.get('totalAmount')) || 0
        };
    }

    initializeApp() {
        this.renderPaymentSummary();
        this.setupEventListeners();
        this.setupPaymentMethodToggle();
    }

    setupEventListeners() {
        // Payment form submission
        const paymentForm = document.getElementById('paymentForm');
        paymentForm.addEventListener('submit', (e) => {
            e.preventDefault();
            this.processPayment();
        });

        // Cancel payment button
        const cancelPayment = document.getElementById('cancelPayment');
        cancelPayment.addEventListener('click', () => {
            if (confirm('Are you sure you want to cancel this payment?')) {
                window.history.back();
            }
        });

        // Success buttons
        const viewBooking = document.getElementById('viewBooking');
        viewBooking.addEventListener('click', () => {
            // Navigate to booking details page
            window.location.href = `/booking-details?id=${this.paymentData.paidAt}`;
        });

        const goHome = document.getElementById('goHome');
        goHome.addEventListener('click', () => {
            window.location.href = '/';
        });

        // Error modal buttons
        const closeErrorModal = document.getElementById('closeErrorModal');
        closeErrorModal.addEventListener('click', () => {
            this.hideErrorModal();
        });

        const retryPayment = document.getElementById('retryPayment');
        retryPayment.addEventListener('click', () => {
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

    setupPaymentMethodToggle() {
        const paymentMethods = document.querySelectorAll('input[name="paymentMethod"]');

        paymentMethods.forEach(method => {
            method.addEventListener('change', (e) => {
                this.togglePaymentDetails(e.target.value);
            });
        });

        // Initialize with card details visible
        this.togglePaymentDetails('CARD');
    }

    togglePaymentDetails(method) {
        const cardDetails = document.getElementById('cardDetails');
        const bankTransferDetails = document.getElementById('bankTransferDetails');

        if (method === 'CARD') {
            cardDetails.classList.remove('hidden');
            bankTransferDetails.classList.add('hidden');
        } else if (method === 'BANK_TRANSFER') {
            cardDetails.classList.add('hidden');
            bankTransferDetails.classList.remove('hidden');
        } else {
            cardDetails.classList.add('hidden');
            bankTransferDetails.classList.add('hidden');
        }
    }

    renderPaymentSummary() {
        const paymentSummary = document.getElementById('paymentSummary');

        if (!this.paymentData.paidAt || !this.paymentData.totalAmount) {
            paymentSummary.innerHTML = `
                <div class="text-red-400 text-center py-4">
                    <p>Invalid payment data. Please check the URL parameters.</p>
                    <p class="text-sm mt-2">Required: type, paidAt, totalAmount</p>
                </div>
            `;
            return;
        }

        paymentSummary.innerHTML = `
            <div class="bg-black p-4 rounded-lg space-y-3">
                <div class="flex justify-between">
                    <span class="text-gray-400">Payment Type:</span>
                    <span class="font-semibold">${this.paymentData.type.toUpperCase()} PAYMENT</span>
                </div>
                <div class="flex justify-between">
                    <span class="text-gray-400">Booking ID:</span>
                    <span class="font-semibold">#${this.paymentData.paidAt.toString().padStart(3, '0')}</span>
                </div>
                <div class="flex justify-between">
                    <span class="text-gray-400">User Email:</span>
                    <span class="font-semibold">${USER_EMAIL}</span>
                </div>
                <div class="flex justify-between text-lg font-bold border-t border-gray-600 pt-3">
                    <span>Total Amount:</span>
                    <span class="text-netflix-red">LKR ${this.paymentData.totalAmount.toLocaleString()}.00</span>
                </div>
            </div>
            <div class="text-sm text-gray-400 text-center">
                <p>Please complete the payment to confirm your booking</p>
            </div>
        `;
    }

    async processPayment() {
        // Validate form
        if (!this.validateForm()) {
            return;
        }

        this.showLoading();

        const formData = this.getFormData();

        try {
            const response = await fetch(API_BASE_URL, {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json',
                },
                body: JSON.stringify(formData)
            });

            const result = await response.json();

            if (response.ok) {
                this.showSuccess();
            } else {
                throw new Error(result.message || 'Failed to process payment');
            }
        } catch (error) {
            this.showError(error.message);
        }
    }

    getFormData() {
        const paymentMethod = document.querySelector('input[name="paymentMethod"]:checked').value;

        return {
            paidAmount: this.paymentData.totalAmount,
            paidAt: this.paymentData.paidAt,
            paymentType: PaymentType.BOOKING,
            paymentMethod: paymentMethod,
            status: PaymentStatus.COMPLETED, // Assuming immediate completion for demo
            paidBy: USER_EMAIL,
            additionalNote: document.getElementById('additionalNote').value
        };
    }

    validateForm() {
        const termsAgreed = document.getElementById('termsAgreement').checked;
        const paymentMethod = document.querySelector('input[name="paymentMethod"]:checked').value;

        if (!termsAgreed) {
            this.showError('Please agree to the Terms and Conditions');
            return false;
        }

        if (paymentMethod === 'CARD') {
            const cardNumber = document.getElementById('cardNumber').value;
            const expiryDate = document.getElementById('expiryDate').value;
            const cvv = document.getElementById('cvv').value;
            const cardHolder = document.getElementById('cardHolder').value;

            if (!cardNumber || !expiryDate || !cvv || !cardHolder) {
                this.showError('Please fill in all card details');
                return false;
            }

            // Basic card validation
            if (cardNumber.replace(/\s/g, '').length !== 16) {
                this.showError('Please enter a valid 16-digit card number');
                return false;
            }

            if (!/^\d{2}\/\d{2}$/.test(expiryDate)) {
                this.showError('Please enter expiry date in MM/YY format');
                return false;
            }

            if (cvv.length !== 3) {
                this.showError('Please enter a valid 3-digit CVV');
                return false;
            }
        }

        if (paymentMethod === 'BANK_TRANSFER') {
            const bankName = document.getElementById('bankName').value;
            const accountNumber = document.getElementById('accountNumber').value;

            if (!bankName || !accountNumber) {
                this.showError('Please fill in all bank transfer details');
                return false;
            }
        }

        return true;
    }

    showLoading() {
        document.getElementById('paymentForm').classList.add('hidden');
        document.getElementById('loadingSpinner').classList.remove('hidden');
    }

    showSuccess() {
        document.getElementById('loadingSpinner').classList.add('hidden');
        document.getElementById('successMessage').classList.remove('hidden');
    }

    showError(message) {
        document.getElementById('errorMessage').textContent = message;
        document.getElementById('errorModal').classList.remove('hidden');
        document.getElementById('loadingSpinner').classList.add('hidden');
    }

    hideErrorModal() {
        document.getElementById('errorModal').classList.add('hidden');
    }
}

// Initialize the payment manager when the DOM is loaded
document.addEventListener('DOMContentLoaded', () => {
    new PaymentManager();
});
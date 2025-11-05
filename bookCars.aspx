<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="bookCars.aspx.cs" Inherits="CarRentingSystems.WebForm7" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
   <!-- Header -->
    <div class="header">
        <div class="container-main">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h1><i class="bi bi-calendar-check me-2"></i>Book Your Car</h1>
                    <p class="mb-0">Complete your booking in just a few steps</p>
                </div>
                <div>
                    <span class="car-id-badge me-3" id="carIdBadge">Car ID: Loading...</span>
                    <a href="cars.html" class="btn btn-light">
                        <i class="bi bi-arrow-left me-2"></i>Back to Cars
                    </a>
                </div>
            </div>
        </div>
    </div>

    <div class="container-main">
        <!-- Loading Spinner -->
        <div class="loading-spinner" id="loadingSpinner">
            <div class="spinner-border text-primary" role="status">
                <span class="visually-hidden">Loading...</span>
            </div>
            <p class="mt-2">Loading booking information for Car ID: <span id="loadingCarId"></span>...</p>
        </div>

        <div class="row" id="bookingContent" style="display: none;">
            <!-- Left Column - Booking Form -->
            <div class="col-lg-8">
                <div class="booking-card">
                    <!-- Car Information -->
                    <div class="car-summary">
                        <div class="row">
                            <div class="col-md-4">
                                <div id="carImageContainer">
                                    <!-- Car image will be loaded here -->
                                </div>
                            </div>
                            <div class="col-md-8">
                                <div class="d-flex justify-content-between align-items-start">
                                    <h3 id="carTitle">Car Details</h3>
                                    <span class="car-id-badge" id="carIdDisplay">Car ID: -</span>
                                </div>
                                <div class="row">
                                    <div class="col-md-6">
                                        <p><strong>Make/Model:</strong> <span id="carMakeModel">-</span></p>
                                        <p><strong>Daily Rate:</strong> <span id="carDailyRate">-</span></p>
                                    </div>
                                    <div class="col-md-6">
                                        <p><strong>Year:</strong> <span id="carYear">-</span></p>
                                        <p><strong>Color:</strong> <span id="carColor">-</span></p>
                                    </div>
                                </div>
                                <p><strong>License Plate:</strong> <span id="carLicensePlate">-</span></p>
                                <p><strong>Location:</strong> <span id="carLocation">-</span></p>
                            </div>
                        </div>
                    </div>

                    <form id="bookingForm">
                        <!-- Hidden carID field for form submission -->
                        <input type="hidden" id="carID" name="carID" value="">
                        
                        <!-- Rental Dates Section -->
                        <div class="form-section">
                            <h4 class="section-title"><i class="bi bi-calendar-range"></i>Rental Dates</h4>
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="rentalDate" class="form-label required">Pick-up Date</label>
                                    <input type="date" class="form-control" id="rentalDate" name="rentalDate" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label for="returnDate" class="form-label required">Return Date</label>
                                    <input type="date" class="form-control" id="returnDate" name="returnDate" required>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="numberOfCars" class="form-label">Number of Cars</label>
                                    <select class="form-select" id="numberOfCars" name="numberOfCars">
                                        <option value="1" selected>1 Car</option>
                                        <option value="2">2 Cars</option>
                                        <option value="3">3 Cars</option>
                                    </select>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label class="form-label">Rental Duration</label>
                                    <p class="form-control-plaintext" id="rentalDuration">0 days</p>
                                </div>
                            </div>
                        </div>

                        <!-- Driver License Verification -->
                        <div class="form-section">
                            <h4 class="section-title"><i class="bi bi-person-badge"></i>Driver License</h4>
                            <div id="licenseStatus">
                                <!-- License status will be loaded here -->
                            </div>
                            <div id="licenseUploadSection" style="display: none;">
                                <div class="alert alert-warning">
                                    <i class="bi bi-exclamation-triangle me-2"></i>
                                    Please upload your valid driver's license to proceed with booking.
                                </div>
                                <button type="button" class="btn btn-outline-primary" onclick="uploadLicense()">
                                    <i class="bi bi-upload me-2"></i>Upload Driver License
                                </button>
                            </div>
                        </div>

                        <!-- Payment Method -->
                        <div class="form-section">
                            <h4 class="section-title"><i class="bi bi-credit-card"></i>Payment Method</h4>
                            <div id="bankCardsContainer">
                                <!-- Bank cards will be loaded here -->
                            </div>
                            <button type="button" class="btn btn-outline-primary mt-2" onclick="addBankCard()">
                                <i class="bi bi-plus-circle me-2"></i>Add New Payment Method
                            </button>
                        </div>

                        <!-- Promo Code -->
                        <div class="form-section">
                            <h4 class="section-title"><i class="bi bi-tag"></i>Promo Code</h4>
                            <div class="row">
                                <div class="col-md-8 mb-3">
                                    <input type="text" class="form-control" id="promoCode" name="promoCode" placeholder="Enter promo code">
                                </div>
                                <div class="col-md-4 mb-3">
                                    <button type="button" class="btn btn-outline-primary w-100" onclick="applyPromoCode()">
                                        Apply Code
                                    </button>
                                </div>
                            </div>
                            <div id="promoMessage"></div>
                        </div>

                        <!-- Terms and Conditions -->
                        <div class="form-section">
                            <div class="form-check mb-3">
                                <input class="form-check-input" type="checkbox" id="termsAgreement" required>
                                <label class="form-check-label" for="termsAgreement">
                                    I agree to the <a href="#" data-bs-toggle="modal" data-bs-target="#termsModal">Terms and Conditions</a>
                                </label>
                            </div>
                        </div>

                        <!-- Submit Button -->
                        <button type="submit" class="btn btn-book" id="submitBookingBtn">
                            <i class="bi bi-lock-fill me-2"></i>Complete Booking for Car ID: <span id="submitCarId">-</span>
                        </button>
                    </form>
                </div>
            </div>

            <!-- Right Column - Price Summary -->
            <div class="col-lg-4">
                <div class="booking-card">
                    <h4 class="section-title"><i class="bi bi-receipt"></i>Price Summary</h4>
                    
                    <div class="price-breakdown">
                        <div class="price-item">
                            <span>Car ID: <strong id="summaryCarId">-</strong></span>
                            <span id="carModelSummary">-</span>
                        </div>
                        <div class="price-item">
                            <span>Daily Rate (<span id="summaryDays">0</span> days)</span>
                            <span id="dailyRateAmount">R0.00</span>
                        </div>
                        <div class="price-item">
                            <span>Number of Cars</span>
                            <span id="carsCount">1</span>
                        </div>
                        <div class="price-item" id="promoDiscountItem" style="display: none;">
                            <span>Promo Discount</span>
                            <span id="promoDiscountAmount">-R0.00</span>
                        </div>
                        <div class="price-total">
                            <span>Total Amount</span>
                            <span id="totalAmount">R0.00</span>
                        </div>
                    </div>

                    <div class="alert alert-info">
                        <i class="bi bi-info-circle me-2"></i>
                        <strong>Booking Car ID:</strong> <span id="infoCarId">-</span><br>
                        <strong>Payment Information:</strong> Amount will be deducted daily from your selected payment method.
                    </div>

                    <!-- Car Features -->
                    <h5 class="mt-4">Car Information</h5>
                    <div id="carFeaturesList">
                        <!-- Car features will be loaded here -->
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Terms and Conditions Modal -->
    <div class="modal fade" id="termsModal" tabindex="-1" aria-labelledby="termsModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="termsModalLabel">Terms and Conditions</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <h6>Rental Agreement</h6>
                    <p>By completing this booking, you agree to the following terms:</p>
                    <ul>
                        <li>You must possess a valid driver's license</li>
                        <li>The car must be returned in the same condition as rented</li>
                        <li>Additional charges may apply for late returns or damages</li>
                        <li>Fuel is not included in the rental price</li>
                        <li>Insurance coverage is provided as per our standard policy</li>
                    </ul>
                    <h6>Payment Terms</h6>
                    <p>Payment will be processed daily for the duration of the rental period.</p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Global variables to store data from database
        let currentUser = null;
        let userDriverLicense = null;
        let userBankDetails = [];
        let promotions = [];
        let selectedCar = null;
        let currentCarID = null;

        // Get car ID from URL parameters
        const urlParams = new URLSearchParams(window.location.search);
        const carId = urlParams.get('carId');
        currentCarID = carId;

        // Initialize the page
        document.addEventListener('DOMContentLoaded', function () {
            if (!currentCarID) {
                alert('No car selected. Please go back and select a car to book.');
                window.location.href = 'cars.html';
                return;
            }
            loadBookingData();
        });

        async function loadBookingData() {
            showLoading(true);

            try {
                // Update loading display with carID
                document.getElementById('loadingCarId').textContent = currentCarID;
                document.getElementById('carIdBadge').textContent = `Car ID: ${currentCarID}`;

                // Load all required data in parallel
                await Promise.all([
                    loadCurrentUser(),
                    loadCarDetails(currentCarID),
                    loadDriverLicense(),
                    loadBankDetails(),
                    loadPromotions()
                ]);

                initializeBookingPage();
                setupEventListeners();
                showLoading(false);

            } catch (error) {
                console.error('Error loading booking data:', error);
                alert('Error loading booking information for Car ID: ' + currentCarID + '. Please try again.');
                showLoading(false);
            }
        }

        function showLoading(show) {
            document.getElementById('loadingSpinner').style.display = show ? 'block' : 'none';
            document.getElementById('bookingContent').style.display = show ? 'none' : 'block';
        }

        async function loadCurrentUser() {
            // In a real application, this would be an API call to get current user from session
            try {
                const response = await fetch('/api/users/current', {
                    method: 'GET',
                    headers: {
                        'Content-Type': 'application/json',
                        'Authorization': 'Bearer ' + localStorage.getItem('authToken')
                    }
                });

                if (response.ok) {
                    currentUser = await response.json();
                } else {
                    // Fallback to default user for demo
                    currentUser = {
                        UserID: 101,
                        FirstName: 'John',
                        LastName: 'Doe',
                        Email: 'john.doe@example.com',
                        Role: 'Customer'
                    };
                }
            } catch (error) {
                console.error('Error loading user:', error);
                // Fallback for demo purposes
                currentUser = {
                    UserID: 101,
                    FirstName: 'John',
                    LastName: 'Doe',
                    Email: 'john.doe@example.com',
                    Role: 'Customer'
                };
            }
        }

        async function loadCarDetails(carID) {
            if (!carID) {
                throw new Error('Car ID is required');
            }

            try {
                const response = await fetch(`/api/cars/${carID}`, {
                    method: 'GET',
                    headers: {
                        'Content-Type': 'application/json'
                    }
                });

                if (response.ok) {
                    selectedCar = await response.json();
                    // Ensure carID is set from the database response
                    if (selectedCar && selectedCar.CarID) {
                        currentCarID = selectedCar.CarID;
                    }
                } else {
                    throw new Error('Failed to load car details for Car ID: ' + carID);
                }
            } catch (error) {
                console.error('Error loading car details:', error);
                throw error;
            }
        }

        async function loadDriverLicense() {
            if (!currentUser) return;

            try {
                const response = await fetch(`/api/driverlicenses/user/${currentUser.UserID}`, {
                    method: 'GET',
                    headers: {
                        'Content-Type': 'application/json',
                        'Authorization': 'Bearer ' + localStorage.getItem('authToken')
                    }
                });

                if (response.ok) {
                    const licenses = await response.json();
                    userDriverLicense = licenses.length > 0 ? licenses[0] : null;
                }
            } catch (error) {
                console.error('Error loading driver license:', error);
                userDriverLicense = null;
            }
        }

        async function loadBankDetails() {
            if (!currentUser) return;

            try {
                const response = await fetch(`/api/userbankdetails/user/${currentUser.UserID}`, {
                    method: 'GET',
                    headers: {
                        'Content-Type': 'application/json',
                        'Authorization': 'Bearer ' + localStorage.getItem('authToken')
                    }
                });

                if (response.ok) {
                    userBankDetails = await response.json();
                }
            } catch (error) {
                console.error('Error loading bank details:', error);
                userBankDetails = [];
            }
        }

        async function loadPromotions() {
            try {
                const response = await fetch('/api/promotions/active', {
                    method: 'GET',
                    headers: {
                        'Content-Type': 'application/json'
                    }
                });

                if (response.ok) {
                    promotions = await response.json();
                }
            } catch (error) {
                console.error('Error loading promotions:', error);
                promotions = [];
            }
        }

        function initializeBookingPage() {
            // Set carID in all relevant places
            document.getElementById('carID').value = currentCarID;
            document.getElementById('carIdDisplay').textContent = `Car ID: ${currentCarID}`;
            document.getElementById('submitCarId').textContent = currentCarID;
            document.getElementById('summaryCarId').textContent = currentCarID;
            document.getElementById('infoCarId').textContent = currentCarID;

            // Display car details from database
            displayCarDetails();

            // Load user license status from database
            displayLicenseStatus();

            // Load bank cards from database
            displayBankCards();

            // Set minimum dates
            setMinDates();

            // Calculate initial price
            calculatePrice();
        }

        function setupEventListeners() {
            // Date change listeners
            document.getElementById('rentalDate').addEventListener('change', calculatePrice);
            document.getElementById('returnDate').addEventListener('change', calculatePrice);
            document.getElementById('numberOfCars').addEventListener('change', calculatePrice);

            // Form submission
            document.getElementById('bookingForm').addEventListener('submit', submitBooking);
        }

        function displayCarDetails() {
            if (!selectedCar) return;

            // Car image
            const imageContainer = document.getElementById('carImageContainer');
            if (selectedCar.ImageURL) {
                imageContainer.innerHTML = `<img src="${selectedCar.ImageURL}" alt="${selectedCar.Make} ${selectedCar.Model}" class="car-image">`;
            } else {
                imageContainer.innerHTML = `
                    <div class="car-image-placeholder">
                        <i class="bi bi-car-front"></i>
                    </div>
                `;
            }

            // Car details from database
            document.getElementById('carTitle').textContent = `${selectedCar.Make} ${selectedCar.Model}`;
            document.getElementById('carMakeModel').textContent = `${selectedCar.Make} ${selectedCar.Model}`;
            document.getElementById('carDailyRate').textContent = `R${selectedCar.DailyRate}/day`;
            document.getElementById('carYear').textContent = selectedCar.Year;
            document.getElementById('carColor').textContent = selectedCar.Color;
            document.getElementById('carLicensePlate').textContent = selectedCar.LicensePlate;
            document.getElementById('carLocation').textContent = selectedCar.LocationAddress;
            document.getElementById('carModelSummary').textContent = `${selectedCar.Make} ${selectedCar.Model}`;

            // Car features list
            const featuresList = document.getElementById('carFeaturesList');
            featuresList.innerHTML = `
                <div class="feature mb-2"><i class="bi bi-calendar me-2"></i>Year: ${selectedCar.Year}</div>
                <div class="feature mb-2"><i class="bi bi-palette me-2"></i>Color: ${selectedCar.Color}</div>
                <div class="feature mb-2"><i class="bi bi-geo-alt me-2"></i>Location: ${selectedCar.LocationAddress}</div>
                <div class="feature mb-2"><i class="bi bi-card-text me-2"></i>License: ${selectedCar.LicensePlate}</div>
                ${selectedCar.Description ? `<div class="feature mb-2"><i class="bi bi-info-circle me-2"></i>${selectedCar.Description}</div>` : ''}
            `;
        }

        function displayLicenseStatus() {
            const licenseStatus = document.getElementById('licenseStatus');

            if (userDriverLicense && userDriverLicense.IsVerified && userDriverLicense.IsValid) {
                const expiryDate = new Date(userDriverLicense.ExpiryDate);
                const today = new Date();

                if (expiryDate > today) {
                    licenseStatus.innerHTML = `
                        <div class="alert alert-success">
                            <i class="bi bi-check-circle-fill me-2"></i>
                            <strong>License Verified</strong>
                            <p class="mb-0">License: ${userDriverLicense.LicenseNumber} | Valid until: ${expiryDate.toLocaleDateString()}</p>
                        </div>
                    `;
                } else {
                    licenseStatus.innerHTML = `
                        <div class="alert alert-warning">
                            <i class="bi bi-exclamation-triangle me-2"></i>
                            <strong>License Expired</strong>
                            <p class="mb-0">Your driver's license expired on ${expiryDate.toLocaleDateString()}</p>
                        </div>
                    `;
                    document.getElementById('licenseUploadSection').style.display = 'block';
                }
            } else if (userDriverLicense && !userDriverLicense.IsVerified) {
                licenseStatus.innerHTML = `
                    <div class="alert alert-warning">
                        <i class="bi bi-clock me-2"></i>
                        <strong>License Pending Verification</strong>
                        <p class="mb-0">Your license is awaiting admin verification.</p>
                    </div>
                `;
            } else {
                licenseStatus.innerHTML = `
                    <div class="alert alert-warning">
                        <i class="bi bi-exclamation-triangle me-2"></i>
                        <strong>License Required</strong>
                        <p class="mb-0">Please upload your driver's license to proceed with booking.</p>
                    </div>
                `;
                document.getElementById('licenseUploadSection').style.display = 'block';
            }
        }

        function displayBankCards() {
            const container = document.getElementById('bankCardsContainer');

            if (userBankDetails.length === 0) {
                container.innerHTML = `
                    <div class="alert alert-info">
                        <i class="bi bi-info-circle me-2"></i>
                        No payment methods found. Please add a payment method to continue.
                    </div>
                `;
                return;
            }

            container.innerHTML = '';

            userBankDetails.forEach((bank, index) => {
                if (!bank.IsActive) return;

                const bankCard = document.createElement('div');
                bankCard.className = `bank-card ${index === 0 ? 'selected' : ''}`;
                bankCard.onclick = () => selectBankCard(bankCard, bank.BankID);

                // Mask account number for security
                const maskedAccount = bank.AccountNumber.replace(/.(?=.{4})/g, '*');

                bankCard.innerHTML = `
                    <div class="form-check">
                        <input class="form-check-input" type="radio" name="bankCard" value="${bank.BankID}" ${index === 0 ? 'checked' : ''}>
                        <label class="form-check-label">
                            <strong>${bank.BankName}</strong><br>
                            <small class="text-muted">${maskedAccount} • ${bank.AccountHolderName}</small>
                            ${bank.ExpiryDate ? `<br><small class="text-muted">Expires: ${new Date(bank.ExpiryDate).toLocaleDateString()}</small>` : ''}
                        </label>
                    </div>
                `;

                container.appendChild(bankCard);
            });
        }

        function selectBankCard(cardElement, bankId) {
            // Remove selected class from all cards
            document.querySelectorAll('.bank-card').forEach(card => {
                card.classList.remove('selected');
            });

            // Add selected class to clicked card
            cardElement.classList.add('selected');

            // Update radio button
            document.querySelector(`input[value="${bankId}"]`).checked = true;
        }

        function setMinDates() {
            const today = new Date();
            const tomorrow = new Date(today);
            tomorrow.setDate(tomorrow.getDate() + 1);

            const rentalDateInput = document.getElementById('rentalDate');
            const returnDateInput = document.getElementById('returnDate');

            rentalDateInput.min = today.toISOString().split('T')[0];
            returnDateInput.min = tomorrow.toISOString().split('T')[0];

            // Set default dates (today + 1 day for rental, today + 3 days for return)
            const defaultRentalDate = new Date(today);
            defaultRentalDate.setDate(defaultRentalDate.getDate() + 1);
            const defaultReturnDate = new Date(today);
            defaultReturnDate.setDate(defaultReturnDate.getDate() + 3);

            rentalDateInput.value = defaultRentalDate.toISOString().split('T')[0];
            returnDateInput.value = defaultReturnDate.toISOString().split('T')[0];
        }

        function calculatePrice() {
            const rentalDate = new Date(document.getElementById('rentalDate').value);
            const returnDate = new Date(document.getElementById('returnDate').value);
            const numberOfCars = parseInt(document.getElementById('numberOfCars').value);

            // Validate dates
            if (!rentalDate || !returnDate || returnDate <= rentalDate) {
                document.getElementById('rentalDuration').textContent = '0 days';
                document.getElementById('summaryDays').textContent = '0';
                document.getElementById('dailyRateAmount').textContent = 'R0.00';
                document.getElementById('carsCount').textContent = '1';
                document.getElementById('totalAmount').textContent = 'R0.00';
                return;
            }

            // Calculate number of days
            const timeDiff = returnDate.getTime() - rentalDate.getTime();
            const numberOfDays = Math.ceil(timeDiff / (1000 * 3600 * 24));

            // Get car daily rate from database
            const dailyRate = selectedCar ? selectedCar.DailyRate : 0;

            // Calculate amounts
            const baseAmount = dailyRate * numberOfDays * numberOfCars;
            const discountAmount = window.appliedPromoDiscount || 0;
            const totalAmount = baseAmount - discountAmount;

            // Update display
            document.getElementById('rentalDuration').textContent = `${numberOfDays} days`;
            document.getElementById('summaryDays').textContent = numberOfDays;
            document.getElementById('dailyRateAmount').textContent = `R${(dailyRate * numberOfDays).toFixed(2)}`;
            document.getElementById('carsCount').textContent = numberOfCars;
            document.getElementById('totalAmount').textContent = `R${totalAmount.toFixed(2)}`;

            // Store calculated values for form submission
            window.bookingDetails = {
                carID: currentCarID,
                numberOfDays,
                baseAmount,
                discountAmount,
                totalAmount,
                dailyRate
            };
        }

        async function applyPromoCode() {
            const promoCode = document.getElementById('promoCode').value.trim();
            const messageDiv = document.getElementById('promoMessage');

            if (!promoCode) {
                messageDiv.innerHTML = '<div class="promo-error">Please enter a promo code</div>';
                return;
            }

            try {
                // Verify promo code with database
                const response = await fetch(`/api/promotions/validate/${promoCode}`, {
                    method: 'GET',
                    headers: {
                        'Content-Type': 'application/json'
                    }
                });

                if (response.ok) {
                    const promotion = await response.json();

                    if (promotion && promotion.IsActive) {
                        const discountPercentage = promotion.DiscountPercentage / 100;
                        const baseAmount = window.bookingDetails?.baseAmount || 0;
                        const discountAmount = baseAmount * discountPercentage;

                        window.appliedPromoDiscount = discountAmount;
                        window.appliedPromoCode = promoCode;
                        window.appliedPromotion = promotion;

                        // Show discount in UI
                        document.getElementById('promoDiscountItem').style.display = 'flex';
                        document.getElementById('promoDiscountAmount').textContent = `-R${discountAmount.toFixed(2)}`;

                        messageDiv.innerHTML = `<div class="promo-success">${promotion.Description} - ${promotion.DiscountPercentage}% discount applied!</div>`;

                        // Recalculate price with discount
                        calculatePrice();
                    } else {
                        throw new Error('Promotion not active');
                    }
                } else {
                    throw new Error('Invalid promo code');
                }

            } catch (error) {
                messageDiv.innerHTML = '<div class="promo-error">Invalid or expired promo code</div>';
                window.appliedPromoDiscount = 0;
                window.appliedPromoCode = null;
                window.appliedPromotion = null;
                document.getElementById('promoDiscountItem').style.display = 'none';
                calculatePrice();
            }
        }

        function uploadLicense() {
            // In a real app, this would open a file upload dialog and process the license
            alert('Redirecting to license upload page...');
            window.location.href = 'upload-license.html';
        }

        function addBankCard() {
            // In a real app, this would open a form to add a new bank card
            alert('Redirecting to add payment method page...');
            window.location.href = 'add-payment-method.html';
        }

        async function submitBooking(event) {
            event.preventDefault();

            // Validate license
            if (!userDriverLicense || !userDriverLicense.IsVerified || !userDriverLicense.IsValid) {
                alert('Please ensure your driver license is verified and valid before booking.');
                return;
            }

            // Validate license expiry
            const expiryDate = new Date(userDriverLicense.ExpiryDate);
            const today = new Date();
            if (expiryDate <= today) {
                alert('Your driver license has expired. Please upload a valid license.');
                return;
            }

            // Validate dates
            const rentalDate = new Date(document.getElementById('rentalDate').value);
            const returnDate = new Date(document.getElementById('returnDate').value);
            if (returnDate <= rentalDate) {
                alert('Return date must be after rental date.');
                return;
            }

            // Get selected bank card
            const selectedBankCard = document.querySelector('input[name="bankCard"]:checked');
            if (!selectedBankCard) {
                alert('Please select a payment method.');
                return;
            }

            // Prepare booking data for database
            const bookingData = {
                UserID: currentUser.UserID,
                CarID: currentCarID, // Using the carID from URL/database
                RentalDate: document.getElementById('rentalDate').value,
                ReturnDate: document.getElementById('returnDate').value,
                NumberOfCars: parseInt(document.getElementById('numberOfCars').value),
                NumberOfDays: window.bookingDetails.numberOfDays,
                OriginalAmount: window.bookingDetails.baseAmount,
                DiscountAmount: window.appliedPromoDiscount || 0,
                TotalAmount: window.bookingDetails.totalAmount,
                PromoCode: window.appliedPromoCode,
                Status: 'Pending',
                IsPaymentCompleted: false,
                BankID: parseInt(selectedBankCard.value)
            };

            try {
                // Submit booking to database
                const response = await fetch('/api/rentals', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                        'Authorization': 'Bearer ' + localStorage.getItem('authToken')
                    },
                    body: JSON.stringify(bookingData)
                });

                if (response.ok) {
                    const result = await response.json();

                    alert(`Booking confirmed!\n\nCar ID: ${currentCarID}\nCar: ${selectedCar.Make} ${selectedCar.Model}\nBooking ID: ${result.RentalID}\nTotal Amount: R${bookingData.TotalAmount.toFixed(2)}\n\nYou will be redirected to your rentals page.`);

                    // Redirect to rentals page
                    setTimeout(() => {
                        window.location.href = 'my-rentals.html';
                    }, 2000);

                } else {
                    throw new Error('Failed to create booking');
                }

            } catch (error) {
                console.error('Error submitting booking:', error);
                alert('Error creating booking for Car ID: ' + currentCarID + '. Please try again.');
            }
        }
    </script>
</asp:Content>

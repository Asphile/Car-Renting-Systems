<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Cars.aspx.cs" Inherits="CarRentingSystems.WebForm6" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<!-- Header -->
    <div class="header">
        <div class="container-main">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h1><i class="bi bi-car-front me-2"></i>DriveEasy Car Rental</h1>
                    <p class="mb-0">Rent your perfect car with ease</p>
                </div>
                <div>
                    <button class="btn btn-light">
                        <i class="bi bi-person-circle me-2"></i>My Account
                    </button>
                </div>
            </div>
        </div>
    </div>

    <div class="container-main">
        <!-- Tabs Navigation -->
        <div class="card card-custom">
            <div class="card-header card-header-custom">
                <ul class="nav nav-tabs nav-tabs-custom" id="mainTabs" role="tablist">
                    <li class="nav-item" role="presentation">
                        <button class="nav-link active" id="cars-tab" data-bs-toggle="tab" data-bs-target="#cars" type="button" role="tab">
                            <i class="bi bi-car-front me-2"></i>Available Cars
                        </button>
                    </li>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="rentals-tab" data-bs-toggle="tab" data-bs-target="#rentals" type="button" role="tab">
                            <i class="bi bi-calendar-check me-2"></i>My Rentals
                        </button>
                    </li>
                </ul>
            </div>

            <div class="card-body">
                <div class="tab-content" id="mainTabsContent">
                    <!-- Cars Tab -->
                    <div class="tab-pane fade show active" id="cars" role="tabpanel">
                        <h2 class="mb-4">Available Cars for Rental</h2>
                        <div class="car-grid" id="carsContainer">
                            <!-- Cars will be dynamically loaded here -->
                        </div>
                    </div>

                    <!-- Rentals Tab -->
                    <div class="tab-pane fade" id="rentals" role="tabpanel">
                        <h2 class="mb-4">My Rental History</h2>
                        
                        <!-- Stats Overview -->
                        <div class="row mb-4">
                            <div class="col-md-3">
                                <div class="card card-custom stats-card">
                                    <div class="stats-number" id="totalRentals">0</div>
                                    <div class="stats-label">Total Rentals</div>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="card card-custom stats-card">
                                    <div class="stats-number" id="activeRentals">0</div>
                                    <div class="stats-label">Active Rentals</div>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="card card-custom stats-card">
                                    <div class="stats-number" id="pendingRentals">0</div>
                                    <div class="stats-label">Pending Approval</div>
                                </div>
                            </div>
                            <div class="col-md-3">
                                <div class="card card-custom stats-card">
                                    <div class="stats-number" id="totalSpent">R0</div>
                                    <div class="stats-label">Total Spent</div>
                                </div>
                            </div>
                        </div>

                        <!-- Rentals Table -->
                        <div class="table-responsive">
                            <table class="table table-hover">
                                <thead class="table-primary">
                                    <tr>
                                        <th>Rental ID</th>
                                        <th>Car</th>
                                        <th>Rental Dates</th>
                                        <th>Duration</th>
                                        <th>Amount</th>
                                        <th>Status</th>
                                        <th>Payment</th>
                                        <th>Actions</th>
                                    </tr>
                                </thead>
                                <tbody id="rentalsTable">
                                    <!-- Rentals will be dynamically loaded here -->
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Car Details Modal -->
    <div class="modal fade" id="carDetailsModal" tabindex="-1" aria-labelledby="carDetailsModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="carDetailsModalLabel">Car Details</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-6">
                            <div id="carImageContainer" class="text-center mb-4">
                                <!-- Car image will be loaded here -->
                            </div>
                        </div>
                        <div class="col-md-6">
                            <form class="readonly-form">
                                <div class="row mb-3">
                                    <div class="col-md-6">
                                        <label class="form-label">Make</label>
                                        <input type="text" class="form-control" id="carMake" readonly>
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label">Model</label>
                                        <input type="text" class="form-control" id="carModel" readonly>
                                    </div>
                                </div>
                                
                                <div class="row mb-3">
                                    <div class="col-md-6">
                                        <label class="form-label">Year</label>
                                        <input type="text" class="form-control" id="carYear" readonly>
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label">Color</label>
                                        <input type="text" class="form-control" id="carColor" readonly>
                                    </div>
                                </div>
                                
                                <div class="row mb-3">
                                    <div class="col-md-6">
                                        <label class="form-label">License Plate</label>
                                        <input type="text" class="form-control" id="carLicensePlate" readonly>
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label">Daily Rate</label>
                                        <input type="text" class="form-control" id="carDailyRate" readonly>
                                    </div>
                                </div>
                                
                                <div class="mb-3">
                                    <label class="form-label">Availability</label>
                                    <div id="carAvailability">
                                        <!-- Availability badge will be loaded here -->
                                    </div>
                                </div>
                                
                                <div class="mb-3">
                                    <label class="form-label">Description</label>
                                    <textarea class="form-control" id="carDescription" rows="3" readonly></textarea>
                                </div>
                                
                                <div class="mb-3">
                                    <label class="form-label">Location Address</label>
                                    <input type="text" class="form-control" id="carLocation" readonly>
                                </div>
                                
                                <div class="row mb-3">
                                    <div class="col-md-6">
                                        <label class="form-label">Latitude</label>
                                        <input type="text" class="form-control" id="carLatitude" readonly>
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label">Longitude</label>
                                        <input type="text" class="form-control" id="carLongitude" readonly>
                                    </div>
                                </div>
                                
                                <div class="mb-3">
                                    <label class="form-label">Added Date</label>
                                    <input type="text" class="form-control" id="carCreatedDate" readonly>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn btn-primary" id="bookThisCarBtn">
                        <i class="bi bi-calendar-check me-2"></i>Book This Car
                    </button>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Current user ID (in a real app, this would come from authentication)
        const currentUserId = 101;

        // Sample car data from your database
        const cars = [
            {
                CarID: 1,
                Make: 'Toyota',
                Model: 'Camry',
                Year: 2023,
                Color: 'White',
                LicensePlate: 'ABC123',
                DailyRate: 45.00,
                IsAvailable: true,
                Description: 'Comfortable sedan with great fuel economy. Features include air conditioning, Bluetooth connectivity, and advanced safety systems.',
                ImageURL: '',
                Latitude: 40.7128,
                Longitude: -74.0060,
                LocationAddress: '123 Main St, New York, NY',
                AddedByAdminID: 1,
                CreatedDate: '2023-10-01'
            },
            {
                CarID: 2,
                Make: 'Honda',
                Model: 'CR-V',
                Year: 2023,
                Color: 'Black',
                LicensePlate: 'DEF456',
                DailyRate: 55.00,
                IsAvailable: true,
                Description: 'Spacious SUV perfect for families. Offers ample cargo space, comfortable seating for 7, and all-wheel drive capability.',
                ImageURL: '',
                Latitude: 40.7128,
                Longitude: -74.0060,
                LocationAddress: '123 Main St, New York, NY',
                AddedByAdminID: 1,
                CreatedDate: '2023-10-02'
            },
            {
                CarID: 3,
                Make: 'BMW',
                Model: 'X5',
                Year: 2023,
                Color: 'Blue',
                LicensePlate: 'GHI789',
                DailyRate: 85.00,
                IsAvailable: false,
                Description: 'Luxury SUV with premium features. Includes leather seats, panoramic sunroof, premium sound system, and advanced driver assistance.',
                ImageURL: '',
                Latitude: 40.7128,
                Longitude: -74.0060,
                LocationAddress: '123 Main St, New York, NY',
                AddedByAdminID: 1,
                CreatedDate: '2023-10-03'
            },
            {
                CarID: 4,
                Make: 'Ford',
                Model: 'Focus',
                Year: 2023,
                Color: 'Red',
                LicensePlate: 'JKL012',
                DailyRate: 35.00,
                IsAvailable: true,
                Description: 'Compact car ideal for city driving. Excellent fuel efficiency, easy parking, and modern infotainment system.',
                ImageURL: '',
                Latitude: 40.7128,
                Longitude: -74.0060,
                LocationAddress: '123 Main St, New York, NY',
                AddedByAdminID: 1,
                CreatedDate: '2023-10-04'
            }
        ];

        // Sample rental data - only for current user
        let rentals = [
            {
                RentalID: 1001,
                UserID: 101, // Current user
                CarID: 1,
                CarInfo: { Make: 'Toyota', Model: 'Camry', Year: 2023 },
                RentalDate: '2023-10-25',
                ReturnDate: '2023-10-30',
                NumberOfCars: 1,
                NumberOfDays: 5,
                OriginalAmount: 225.00,
                DiscountAmount: 0.00,
                TotalAmount: 225.00,
                Status: 'Completed',
                PromoCode: null,
                ApprovedByAdminID: 1,
                ApprovedDate: '2023-10-24',
                IsPaymentCompleted: true,
                PaymentDate: '2023-10-24',
                CreatedDate: '2023-10-23'
            }
        ];

        // Initialize the page
        document.addEventListener('DOMContentLoaded', function () {
            displayCars();
            displayRentals();
            updateRentalStats();
        });

        // Function to determine car class and features
        function getCarClassAndFeatures(car) {
            const classes = {
                'Economy Class': {
                    features: {
                        seats: '5 Seats',
                        bags: '2 Bags',
                        mpg: '40 MPG',
                        transmission: 'Automatic'
                    }
                },
                'SUV': {
                    features: {
                        seats: '7 Seats',
                        bags: '4 Bags',
                        mpg: '28 MPG',
                        transmission: 'Automatic'
                    }
                },
                'Luxury Sedan': {
                    features: {
                        seats: '5 Seats',
                        bags: '3 Bags',
                        mpg: '32 MPG',
                        transmission: 'Automatic'
                    }
                }
            };

            // Determine car class based on make, model, and description
            if (car.Make === 'BMW') {
                return { class: 'Luxury Sedan', features: classes['Luxury Sedan'].features };
            } else if (car.Model.includes('CR-V')) {
                return { class: 'SUV', features: classes['SUV'].features };
            } else {
                return { class: 'Economy Class', features: classes['Economy Class'].features };
            }
        }

        // Check if car is already booked by current user
        function isCarBookedByUser(carId) {
            return rentals.some(rental =>
                rental.CarID === carId && rental.UserID === currentUserId
            );
        }

        // Display cars in the UI
        function displayCars() {
            const container = document.getElementById('carsContainer');
            container.innerHTML = '';

            cars.forEach(car => {
                const { class: carClass, features } = getCarClassAndFeatures(car);
                const isBooked = isCarBookedByUser(car.CarID);
                const isAvailable = car.IsAvailable && !isBooked;

                const carCard = document.createElement('div');
                carCard.className = 'car-card';
                carCard.onclick = () => showCarDetails(car);

                carCard.innerHTML = `
                    ${car.ImageURL ?
                        `<img src="${car.ImageURL}" alt="${car.Make} ${car.Model}" class="car-image">` :
                        `<div class="car-image-placeholder">
                            <i class="bi bi-car-front"></i>
                        </div>`
                    }
                    
                    <div class="car-class">${carClass}</div>
                    <div class="car-price">R${car.DailyRate}/day</div>
                    
                    <div class="car-features">
                        <div class="feature">
                            <span class="feature-icon">📌</span>
                            <span>${features.seats}</span>
                        </div>
                        <div class="feature">
                            <span class="feature-icon">🧳</span>
                            <span>${features.bags}</span>
                        </div>
                        <div class="feature">
                            <span class="feature-icon">🖩</span>
                            <span>${features.mpg}</span>
                        </div>
                        <div class="feature">
                            <span class="feature-icon">👍</span>
                            <span>${features.transmission}</span>
                        </div>
                    </div>
                    
                    <button class="btn-book" ${!isAvailable ? 'disabled' : ''} onclick="event.stopPropagation(); ${isAvailable ? `redirectToBookCars(${car.CarID})` : ''}">
                        ${isBooked ? 'Already Booked' : (car.IsAvailable ? 'Book Now' : 'Not Available')}
                    </button>
                `;

                container.appendChild(carCard);
            });
        }

        // Show car details in modal
        function showCarDetails(car) {
            const isBooked = isCarBookedByUser(car.CarID);
            const isAvailable = car.IsAvailable && !isBooked;

            // Set modal title
            document.getElementById('carDetailsModalLabel').textContent = `${car.Make} ${car.Model} Details`;

            // Set car image
            const imageContainer = document.getElementById('carImageContainer');
            if (car.ImageURL) {
                imageContainer.innerHTML = `<img src="${car.ImageURL}" alt="${car.Make} ${car.Model}" class="car-image">`;
            } else {
                imageContainer.innerHTML = `
                    <div class="car-image-placeholder">
                        <i class="bi bi-car-front"></i>
                    </div>
                `;
            }

            // Fill form fields with car data
            document.getElementById('carMake').value = car.Make;
            document.getElementById('carModel').value = car.Model;
            document.getElementById('carYear').value = car.Year;
            document.getElementById('carColor').value = car.Color;
            document.getElementById('carLicensePlate').value = car.LicensePlate;
            document.getElementById('carDailyRate').value = `R${car.DailyRate}/day`;
            document.getElementById('carDescription').value = car.Description;
            document.getElementById('carLocation').value = car.LocationAddress;
            document.getElementById('carLatitude').value = car.Latitude;
            document.getElementById('carLongitude').value = car.Longitude;
            document.getElementById('carCreatedDate').value = new Date(car.CreatedDate).toLocaleDateString();

            // Set availability badge
            const availabilityDiv = document.getElementById('carAvailability');
            if (isBooked) {
                availabilityDiv.innerHTML = '<span class="availability-badge unavailable">Already Booked By You</span>';
            } else if (car.IsAvailable) {
                availabilityDiv.innerHTML = '<span class="availability-badge available">Available</span>';
            } else {
                availabilityDiv.innerHTML = '<span class="availability-badge unavailable">Not Available</span>';
            }

            // Set book button state
            const bookBtn = document.getElementById('bookThisCarBtn');
            if (isAvailable) {
                bookBtn.disabled = false;
                bookBtn.className = 'btn btn-primary';
                bookBtn.innerHTML = '<i class="bi bi-calendar-check me-2"></i>Book This Car';
                bookBtn.onclick = () => {
                    const modal = bootstrap.Modal.getInstance(document.getElementById('carDetailsModal'));
                    modal.hide();
                    redirectToBookCars(car.CarID);
                };
            } else {
                bookBtn.disabled = true;
                bookBtn.className = 'btn btn-secondary';
                bookBtn.innerHTML = isBooked ?
                    '<i class="bi bi-check-circle me-2"></i>Already Booked' :
                    '<i class="bi bi-x-circle me-2"></i>Not Available';
                bookBtn.onclick = null;
            }

            // Show the modal
            const modal = new bootstrap.Modal(document.getElementById('carDetailsModal'));
            modal.show();
        }

        // Function to redirect to bookCars.aspx
        function redirectToBookCars(carId) {
            const car = cars.find(c => c.CarID === carId);
            if (!car) return;

            if (car.IsAvailable && !isCarBookedByUser(carId)) {
                // Redirect to bookCars.aspx with the car ID as a parameter
                window.location.href = `bookCars.aspx?carId=${carId}`;
            } else {
                alert('Sorry, this car is not available for booking.');
            }
        }

        // Function to create a new rental (simulate booking process)
        function createRental(carId, rentalDate, returnDate, promoCode = null) {
            const car = cars.find(c => c.CarID === carId);
            if (!car) return null;

            const rentalDateObj = new Date(rentalDate);
            const returnDateObj = new Date(returnDate);
            const numberOfDays = Math.ceil((returnDateObj - rentalDateObj) / (1000 * 60 * 60 * 24));

            const discountAmount = promoCode ? car.DailyRate * numberOfDays * 0.1 : 0; // 10% discount for promo code
            const totalAmount = (car.DailyRate * numberOfDays) - discountAmount;

            const newRental = {
                RentalID: Date.now(), // Simple ID generation
                UserID: currentUserId,
                CarID: carId,
                CarInfo: { Make: car.Make, Model: car.Model, Year: car.Year },
                RentalDate: rentalDate,
                ReturnDate: returnDate,
                NumberOfCars: 1,
                NumberOfDays: numberOfDays,
                OriginalAmount: car.DailyRate * numberOfDays,
                DiscountAmount: discountAmount,
                TotalAmount: totalAmount,
                Status: 'Pending',
                PromoCode: promoCode,
                ApprovedByAdminID: null,
                ApprovedDate: null,
                IsPaymentCompleted: false,
                PaymentDate: null,
                CreatedDate: new Date().toISOString().split('T')[0]
            };

            rentals.push(newRental);
            return newRental;
        }

        // Display rentals in the table (only for current user)
        function displayRentals() {
            const tableBody = document.getElementById('rentalsTable');
            tableBody.innerHTML = '';

            const userRentals = rentals.filter(rental => rental.UserID === currentUserId);

            if (userRentals.length === 0) {
                tableBody.innerHTML = `
                    <tr>
                        <td colspan="8" class="text-center py-4">
                            <i class="bi bi-calendar-x" style="font-size: 3rem; color: #6c757d;"></i>
                            <h5 class="mt-3">No rentals found</h5>
                            <p>You haven't rented any cars yet.</p>
                        </td>
                    </tr>
                `;
                return;
            }

            userRentals.forEach(rental => {
                const row = document.createElement('tr');

                // Format dates
                const rentalDate = new Date(rental.RentalDate).toLocaleDateString();
                const returnDate = new Date(rental.ReturnDate).toLocaleDateString();

                // Status badge
                const statusBadge = `<span class="status-badge status-${rental.Status.toLowerCase()}">${rental.Status}</span>`;

                // Payment badge
                const paymentBadge = rental.IsPaymentCompleted ?
                    '<span class="badge bg-success">Completed</span>' :
                    '<span class="badge bg-warning">Pending</span>';

                row.innerHTML = `
                    <td>#${rental.RentalID}</td>
                    <td>${rental.CarInfo.Make} ${rental.CarInfo.Model} (${rental.CarInfo.Year})</td>
                    <td>${rentalDate} to ${returnDate}</td>
                    <td>${rental.NumberOfDays} days</td>
                    <td><strong>R${rental.TotalAmount.toFixed(2)}</strong></td>
                    <td>${statusBadge}</td>
                    <td>${paymentBadge}</td>
                    <td>
                        <button class="btn btn-sm btn-outline-primary" onclick="viewRentalDetails(${rental.RentalID})">
                            <i class="bi bi-eye"></i>
                        </button>
                        ${rental.Status === 'Pending' ? `
                            <button class="btn btn-sm btn-outline-danger" onclick="cancelRental(${rental.RentalID})">
                                <i class="bi bi-x-circle"></i>
                            </button>
                        ` : ''}
                    </td>
                `;

                tableBody.appendChild(row);
            });
        }

        // Update rental statistics
        function updateRentalStats() {
            const userRentals = rentals.filter(rental => rental.UserID === currentUserId);
            const totalRentals = userRentals.length;
            const activeRentals = userRentals.filter(r => r.Status === 'Active').length;
            const pendingRentals = userRentals.filter(r => r.Status === 'Pending').length;
            const totalSpent = userRentals
                .filter(r => r.IsPaymentCompleted)
                .reduce((sum, rental) => sum + rental.TotalAmount, 0);

            document.getElementById('totalRentals').textContent = totalRentals;
            document.getElementById('activeRentals').textContent = activeRentals;
            document.getElementById('pendingRentals').textContent = pendingRentals;
            document.getElementById('totalSpent').textContent = `R${totalSpent.toFixed(2)}`;
        }

        // View rental details
        function viewRentalDetails(rentalId) {
            const rental = rentals.find(r => r.RentalID === rentalId && r.UserID === currentUserId);
            if (rental) {
                alert(`Rental Details:\n\nCar: ${rental.CarInfo.Make} ${rental.CarInfo.Model}\nStatus: ${rental.Status}\nTotal Amount: R${rental.TotalAmount}\nPayment: ${rental.IsPaymentCompleted ? 'Completed' : 'Pending'}`);
            }
        }

        // Cancel rental
        function cancelRental(rentalId) {
            const rentalIndex = rentals.findIndex(r => r.RentalID === rentalId && r.UserID === currentUserId);
            if (rentalIndex === -1) return;

            if (confirm('Are you sure you want to cancel this rental?')) {
                rentals.splice(rentalIndex, 1);
                displayRentals();
                displayCars(); // Refresh cars to update booking status
                updateRentalStats();
                alert(`Rental #${rentalId} has been cancelled.`);
            }
        }

        // Simulate booking a car (for demonstration)
        function simulateBooking(carId) {
            const today = new Date();
            const rentalDate = today.toISOString().split('T')[0];
            const returnDate = new Date(today.setDate(today.getDate() + 5)).toISOString().split('T')[0];

            const newRental = createRental(carId, rentalDate, returnDate, 'WELCOME10');
            if (newRental) {
                displayRentals();
                displayCars(); // Refresh cars to update booking status
                updateRentalStats();
                alert(`Successfully booked ${newRental.CarInfo.Make} ${newRental.CarInfo.Model} for R${newRental.TotalAmount.toFixed(2)}`);
            }
        }
    </script>

</asp:Content>

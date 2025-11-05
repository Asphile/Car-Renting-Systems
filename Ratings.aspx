<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Ratings.aspx.cs" Inherits="CarRentingSystems.WebForm8" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Header -->
    <div class="header">
        <div class="container-main">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h1><i class="bi bi-star-fill me-2"></i>Rate Our Service</h1>
                    <p class="mb-0">Share your experience and help us improve</p>
                </div>
                <div>
                    <a href="dashboard.html" class="btn btn-light">
                        <i class="bi bi-arrow-left me-2"></i>Back to Dashboard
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
            <p class="mt-2">Loading ratings and reviews...</p>
        </div>

        <div class="row" id="contentArea" style="display: none;">
            <!-- Rating Statistics -->
            <div class="row mb-4">
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-number" id="averageRating">0.0</div>
                        <div class="stats-label">Average Rating</div>
                        <div class="star-rating readonly mt-2" id="averageStars">
                            <!-- Stars will be dynamically loaded -->
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-number" id="totalRatings">0</div>
                        <div class="stats-label">Total Reviews</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-number" id="fiveStarRatings">0</div>
                        <div class="stats-label">5-Star Reviews</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stats-card">
                        <div class="stats-number" id="userRating">-</div>
                        <div class="stats-label">Your Rating</div>
                    </div>
                </div>
            </div>

            <div class="row">
                <!-- Left Column - Submit Rating -->
                <div class="col-lg-5">
                    <div class="rating-card">
                        <h4 class="section-title"><i class="bi bi-pencil-square"></i>Write a Review</h4>
                        
                        <form id="ratingForm">
                            <!-- Star Rating -->
                            <div class="mb-4">
                                <label class="form-label fw-semibold">How would you rate our service?</label>
                                <div class="star-rating" id="interactiveStars">
                                    <i class="bi bi-star" data-rating="1"></i>
                                    <i class="bi bi-star" data-rating="2"></i>
                                    <i class="bi bi-star" data-rating="3"></i>
                                    <i class="bi bi-star" data-rating="4"></i>
                                    <i class="bi bi-star" data-rating="5"></i>
                                </div>
                                <input type="hidden" id="selectedRating" name="rating" required>
                                <div class="form-text">Click on the stars to rate from 1 to 5</div>
                            </div>
                            
                            <!-- Comment -->
                            <div class="mb-4">
                                <label for="comment" class="form-label fw-semibold">Your Review</label>
                                <textarea class="form-control" id="comment" name="comment" rows="5" 
                                          placeholder="Share your experience with our car rental service..."></textarea>
                                <div class="form-text">Your review will be visible to others after approval.</div>
                            </div>
                            
                            <!-- Submit Button -->
                            <button type="submit" class="btn btn-submit w-100">
                                <i class="bi bi-send me-2"></i>Submit Review
                            </button>
                        </form>
                    </div>

                    <!-- Rating Breakdown -->
                    <div class="rating-card">
                        <h4 class="section-title"><i class="bi bi-bar-chart"></i>Rating Distribution</h4>
                        <div class="rating-breakdown" id="ratingBreakdown">
                            <!-- Rating bars will be dynamically loaded -->
                        </div>
                    </div>
                </div>

                <!-- Right Column - Reviews -->
                <div class="col-lg-7">
                    <div class="rating-card">
                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <h4 class="section-title mb-0"><i class="bi bi-chat-square-text"></i>Customer Reviews</h4>
                            <div class="dropdown">
                                <button class="btn btn-outline-secondary dropdown-toggle" type="button" data-bs-toggle="dropdown">
                                    <i class="bi bi-filter me-2"></i>Filter
                                </button>
                                <ul class="dropdown-menu">
                                    <li><a class="dropdown-item" href="#" onclick="filterReviews('all')">All Reviews</a></li>
                                    <li><a class="dropdown-item" href="#" onclick="filterReviews('5')">5 Stars</a></li>
                                    <li><a class="dropdown-item" href="#" onclick="filterReviews('4')">4 Stars</a></li>
                                    <li><a class="dropdown-item" href="#" onclick="filterReviews('3')">3 Stars</a></li>
                                    <li><a class="dropdown-item" href="#" onclick="filterReviews('2')">2 Stars</a></li>
                                    <li><a class="dropdown-item" href="#" onclick="filterReviews('1')">1 Star</a></li>
                                </ul>
                            </div>
                        </div>
                        
                        <div id="reviewsContainer">
                            <!-- Reviews will be dynamically loaded here -->
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Global variables
        let currentUser = null;
        let companyRatings = [];

        // Initialize the page
        document.addEventListener('DOMContentLoaded', function () {
            loadPageData();
        });

        async function loadPageData() {
            showLoading(true);

            try {
                // Load current user and ratings data in parallel
                await Promise.all([
                    loadCurrentUser(),
                    loadCompanyRatings()
                ]);

                initializeRatingsPage();
                setupEventListeners();
                showLoading(false);

            } catch (error) {
                console.error('Error loading page data:', error);
                alert('Error loading ratings data. Please try again.');
                showLoading(false);
            }
        }

        function showLoading(show) {
            document.getElementById('loadingSpinner').style.display = show ? 'block' : 'none';
            document.getElementById('contentArea').style.display = show ? 'none' : 'block';
        }

        async function loadCurrentUser() {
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
                    throw new Error('Failed to load user data');
                }
            } catch (error) {
                console.error('Error loading current user:', error);
                throw error;
            }
        }

        async function loadCompanyRatings() {
            try {
                const response = await fetch('/api/companyratings', {
                    method: 'GET',
                    headers: {
                        'Content-Type': 'application/json'
                    }
                });

                if (response.ok) {
                    const data = await response.json();
                    companyRatings = data.ratings || [];
                } else {
                    throw new Error('Failed to load ratings data');
                }
            } catch (error) {
                console.error('Error loading company ratings:', error);
                throw error;
            }
        }

        function initializeRatingsPage() {
            calculateStatistics();
            displayRatingBreakdown();
            displayReviews();
            setupStarRating();
            loadUserRating();
        }

        function setupEventListeners() {
            // Form submission
            document.getElementById('ratingForm').addEventListener('submit', submitRating);
        }

        function setupStarRating() {
            const stars = document.querySelectorAll('#interactiveStars .bi-star');
            let currentRating = 0;

            stars.forEach(star => {
                // Hover effect
                star.addEventListener('mouseover', function () {
                    const rating = parseInt(this.getAttribute('data-rating'));
                    highlightStars(rating);
                });

                // Click to set rating
                star.addEventListener('click', function () {
                    currentRating = parseInt(this.getAttribute('data-rating'));
                    document.getElementById('selectedRating').value = currentRating;
                    highlightStars(currentRating);
                });

                // Reset on mouse leave
                star.addEventListener('mouseleave', function () {
                    highlightStars(currentRating);
                });
            });

            function highlightStars(rating) {
                stars.forEach(star => {
                    const starRating = parseInt(star.getAttribute('data-rating'));
                    if (starRating <= rating) {
                        star.classList.remove('bi-star');
                        star.classList.add('bi-star-fill');
                    } else {
                        star.classList.remove('bi-star-fill');
                        star.classList.add('bi-star');
                    }
                });
            }
        }

        function calculateStatistics() {
            const approvedRatings = companyRatings.filter(rating => rating.isApproved);
            const totalRatings = approvedRatings.length;

            if (totalRatings === 0) {
                document.getElementById('averageRating').textContent = '0.0';
                document.getElementById('totalRatings').textContent = '0';
                document.getElementById('fiveStarRatings').textContent = '0';
                updateStarDisplay('averageStars', 0);
                return;
            }

            // Calculate average rating
            const totalScore = approvedRatings.reduce((sum, rating) => sum + rating.rating, 0);
            const averageRating = totalScore / totalRatings;

            // Count 5-star ratings
            const fiveStarCount = approvedRatings.filter(rating => rating.rating === 5).length;

            // Update statistics
            document.getElementById('averageRating').textContent = averageRating.toFixed(1);
            document.getElementById('totalRatings').textContent = totalRatings;
            document.getElementById('fiveStarRatings').textContent = fiveStarCount;

            // Update average stars
            updateStarDisplay('averageStars', averageRating);
        }

        function loadUserRating() {
            if (!currentUser) return;

            const userRating = companyRatings.find(rating =>
                rating.userID === currentUser.userID && rating.isApproved
            );

            if (userRating) {
                document.getElementById('userRating').textContent = userRating.rating + '/5';
            } else {
                document.getElementById('userRating').textContent = 'Not rated';
            }
        }

        function updateStarDisplay(containerId, rating) {
            const container = document.getElementById(containerId);
            if (!container) return;

            container.innerHTML = '';
            const fullStars = Math.floor(rating);
            const hasHalfStar = rating % 1 !== 0;

            for (let i = 1; i <= 5; i++) {
                const star = document.createElement('i');
                if (i <= fullStars) {
                    star.className = 'bi bi-star-fill';
                } else if (i === fullStars + 1 && hasHalfStar) {
                    star.className = 'bi bi-star-half';
                } else {
                    star.className = 'bi bi-star';
                }
                container.appendChild(star);
            }
        }

        function displayRatingBreakdown() {
            const container = document.getElementById('ratingBreakdown');
            const approvedRatings = companyRatings.filter(rating => rating.isApproved);
            const totalRatings = approvedRatings.length;

            if (totalRatings === 0) {
                container.innerHTML = '<p class="text-muted">No ratings yet</p>';
                return;
            }

            // Count ratings for each star level
            const ratingCounts = { 5: 0, 4: 0, 3: 0, 2: 0, 1: 0 };
            approvedRatings.forEach(rating => {
                ratingCounts[rating.rating]++;
            });

            // Create rating bars
            container.innerHTML = '';
            for (let stars = 5; stars >= 1; stars--) {
                const count = ratingCounts[stars];
                const percentage = totalRatings > 0 ? (count / totalRatings) * 100 : 0;

                const ratingBar = document.createElement('div');
                ratingBar.className = 'rating-bar';
                ratingBar.innerHTML = `
                    <div class="rating-label">
                        ${stars} <i class="bi bi-star-fill text-warning"></i>
                    </div>
                    <div class="rating-progress">
                        <div class="rating-fill" style="width: ${percentage}%"></div>
                    </div>
                    <div class="rating-count">${count}</div>
                `;
                container.appendChild(ratingBar);
            }
        }

        function displayReviews(filter = 'all') {
            const container = document.getElementById('reviewsContainer');
            let reviewsToShow = companyRatings.filter(rating => rating.isApproved);

            // Apply filter
            if (filter !== 'all') {
                reviewsToShow = reviewsToShow.filter(rating => rating.rating === parseInt(filter));
            }

            // Sort by date (newest first)
            reviewsToShow.sort((a, b) => new Date(b.createdDate) - new Date(a.createdDate));

            if (reviewsToShow.length === 0) {
                container.innerHTML = `
                    <div class="empty-state">
                        <i class="bi bi-chat-square"></i>
                        <h5>No reviews found</h5>
                        <p>No reviews match your current filter.</p>
                    </div>
                `;
                return;
            }

            container.innerHTML = '';
            reviewsToShow.forEach(review => {
                const reviewCard = document.createElement('div');
                reviewCard.className = 'review-card';

                // Format date
                const reviewDate = new Date(review.createdDate).toLocaleDateString('en-US', {
                    year: 'numeric',
                    month: 'long',
                    day: 'numeric'
                });

                // Get user initials for avatar
                const userInitials = review.userFirstName ?
                    (review.userFirstName.charAt(0) + (review.userLastName ? review.userLastName.charAt(0) : '')) : 'UU';

                reviewCard.innerHTML = `
                    <div class="review-header">
                        <div class="user-info">
                            <div class="user-avatar">
                                ${userInitials}
                            </div>
                            <div>
                                <div class="fw-semibold">${review.userFirstName || 'User'} ${review.userLastName || ''}</div>
                                <div class="star-rating readonly">
                                    ${generateStarsHTML(review.rating)}
                                </div>
                            </div>
                        </div>
                        <div class="review-date">${reviewDate}</div>
                    </div>
                    
                    <div class="review-comment">
                        <p class="mb-0">${review.comment || 'No comment provided'}</p>
                    </div>
                    
                    ${review.adminReply ? `
                    <div class="admin-reply">
                        <div class="d-flex align-items-center mb-2">
                            <span class="admin-badge me-2">Admin</span>
                            <small class="text-muted">Company Response</small>
                        </div>
                        <p class="mb-0">${review.adminReply}</p>
                    </div>
                    ` : ''}
                `;

                container.appendChild(reviewCard);
            });
        }

        function generateStarsHTML(rating) {
            let starsHTML = '';
            for (let i = 1; i <= 5; i++) {
                if (i <= rating) {
                    starsHTML += '<i class="bi bi-star-fill"></i>';
                } else {
                    starsHTML += '<i class="bi bi-star"></i>';
                }
            }
            return starsHTML;
        }

        function filterReviews(rating) {
            displayReviews(rating);
        }

        async function submitRating(event) {
            event.preventDefault();

            if (!currentUser) {
                alert('Please log in to submit a rating.');
                return;
            }

            const formData = new FormData(event.target);
            const rating = parseInt(formData.get('rating'));
            const comment = formData.get('comment').trim();

            // Validation
            if (!rating) {
                alert('Please select a rating by clicking on the stars.');
                return;
            }

            if (!comment) {
                alert('Please write a review comment.');
                return;
            }

            const ratingData = {
                userID: currentUser.userID,
                rating: rating,
                comment: comment
            };

            try {
                const response = await fetch('/api/companyratings', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json',
                        'Authorization': 'Bearer ' + localStorage.getItem('authToken')
                    },
                    body: JSON.stringify(ratingData)
                });

                if (response.ok) {
                    // Reset form
                    event.target.reset();
                    document.getElementById('selectedRating').value = '';
                    document.querySelectorAll('#interactiveStars .bi').forEach(star => {
                        star.classList.remove('bi-star-fill');
                        star.classList.add('bi-star');
                    });

                    // Reload data from server
                    await loadCompanyRatings();
                    initializeRatingsPage();

                    alert('Thank you for your review! It will be visible to others after approval.');

                } else {
                    const error = await response.json();
                    throw new Error(error.message || 'Failed to submit rating');
                }

            } catch (error) {
                console.error('Error submitting rating:', error);
                alert('Error submitting your review. Please try again.');
            }
        }
    </script>
</asp:Content>

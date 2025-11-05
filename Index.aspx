<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Index.aspx.cs" Inherits="CarRentingSystems.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
  <nav class="navbar navbar-expand-lg bg-light shadow-lg">
      <div class="container">
          <a class="navbar-brand" href="index.html">
              <span>  
                  DriveEasy
                  <small>Premium Car Rentals</small>
              </span>
          </a>
          <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
              <span class="navbar-toggler-icon"></span>
          </button>
          <div class="collapse navbar-collapse" id="navbarNav">
              <ul class="navbar-nav ms-auto">
                  <li class="nav-item">
                      <a class="nav-link" href="#home">Home</a>
                  </li>
                  <li class="nav-item">
                      <a class="nav-link" href="#fleet">Our Fleet</a>
                  </li>
                  <li class="nav-item">
                      <a class="nav-link" href="#services">Services</a>
                  </li>
                  <li class="nav-item">
                      <a class="nav-link" href="#about">About Us</a>
                  </li>
                  <li class="nav-item">
                      <a class="nav-link" href="#testimonials">Testimonials</a>
                  </li>
                  <li class="nav-item">
                      <a class="nav-link" href="#contact">Contact</a>
                  </li>
                  <li class="nav-item ms-3">
                      <a class="nav-link custom-btn custom-border-btn btn" href="booking.html">Book Now</a>
                  </li>
              </ul>
          </div>
      </div>
  </nav>
    <main>
        <section class="hero-section text-center" id="home">
            <div class="container">
                <div class="row">
                    <div class="col-lg-8 mx-auto">
                        <h1>Find Your Perfect Ride</h1>
                        <p class="lead mb-4">Premium cars at affordable prices. Experience the freedom of the open road with DriveEasy.</p>
                        <a href="Cars.aspx" class="custom-btn btn me-3">Browse Cars</a>
                        <a href="Login.aspx" class="custom-btn custom-border-btn btn">Book Now</a>
                    </div>
                </div>
            </div>
        </section>

        <section class="section-padding">
            <div class="container">
                <div class="row">
                    <div class="col-lg-10 col-12 text-center mx-auto mb-5">
                        <h2 class="section-title">Why Choose DriveEasy?</h2>
                    </div>
                </div>
                <div class="row">
                    <div class="col-lg-3 col-md-6 col-12 mb-4 mb-lg-0">
                        <div class="featured-block">
                            <i class="bi bi-car-front featured-block-image"></i>
                            <p class="featured-block-text">Wide Selection of <strong>Vehicles</strong></p>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6 col-12 mb-4 mb-lg-0 mb-md-4">
                        <div class="featured-block">
                            <i class="bi bi-credit-card featured-block-image"></i>
                            <p class="featured-block-text">Best <strong>Prices</strong> Guaranteed</p>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6 col-12 mb-4 mb-lg-0 mb-md-4">
                        <div class="featured-block">
                            <i class="bi bi-headset featured-block-image"></i>
                            <p class="featured-block-text">24/7 Customer <strong>Support</strong></p>
                        </div>
                    </div>
                    <div class="col-lg-3 col-md-6 col-12 mb-4 mb-lg-0">
                        <div class="featured-block">
                            <i class="bi bi-shield-check featured-block-image"></i>
                            <p class="featured-block-text">Fully <strong>Insured</strong> Vehicles</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section class="section-padding section-bg" id="fleet">
            <div class="container">
                <div class="row">
                    <div class="col-lg-12 col-12 text-center mb-5">
                        <h2 class="section-title">Our Fleet</h2>
                        <p class="lead">Choose from our wide selection of premium vehicles</p>
                    </div>
                </div>
                <div class="row">
                    <div class="col-lg-4 col-md-6 col-12">
                        <div class="car-card">
                            <img src="https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80" alt="Economy Car">
                            <div class="car-card-body">
                                <h5>Economy Class</h5>
                                <p class="car-price">$35/day</p>
                                <ul class="car-features">
                                    <li><i class="bi bi-people me-2"></i> 5 Seats</li>
                                    <li><i class="bi bi-suitcase me-2"></i> 2 Bags</li>
                                    <li><i class="bi bi-fuel-pump me-2"></i> 40 MPG</li>
                                    <li><i class="bi bi-gear me-2"></i> Automatic</li>
                                </ul>
                                <a href="booking.html" class="custom-btn btn w-100">Book Now</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-4 col-md-6 col-12">
                        <div class="car-card">
                            <img src="https://images.unsplash.com/photo-1555215695-3004980ad54e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80" alt="SUV">
                            <div class="car-card-body">
                                <h5>SUV</h5>
                                <p class="car-price">$65/day</p>
                                <ul class="car-features">
                                    <li><i class="bi bi-people me-2"></i> 7 Seats</li>
                                    <li><i class="bi bi-suitcase me-2"></i> 4 Bags</li>
                                    <li><i class="bi bi-fuel-pump me-2"></i> 28 MPG</li>
                                    <li><i class="bi bi-gear me-2"></i> Automatic</li>
                                </ul>
                                <a href="booking.html" class="custom-btn btn w-100">Book Now</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-4 col-md-6 col-12">
                        <div class="car-card">
                            <img src="https://images.unsplash.com/photo-1544636331-e26879cd4d9b?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80" alt="Luxury Car">
                            <div class="car-card-body">
                                <h5>Luxury Sedan</h5>
                                <p class="car-price">$120/day</p>
                                <ul class="car-features">
                                    <li><i class="bi bi-people me-2"></i> 5 Seats</li>
                                    <li><i class="bi bi-suitcase me-2"></i> 3 Bags</li>
                                    <li><i class="bi bi-fuel-pump me-2"></i> 32 MPG</li>
                                    <li><i class="bi bi-gear me-2"></i> Automatic</li>
                                </ul>
                                <a href="booking.html" class="custom-btn btn w-100">Book Now</a>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="row mt-4">
                    <div class="col-12 text-center">
                        <a href="fleet.html" class="custom-btn custom-border-btn btn">View All Vehicles</a>
                    </div>
                </div>
            </div>
        </section>

        <section class="section-padding" id="services">
            <div class="container">
                <div class="row">
                    <div class="col-lg-6 col-12">
                        <h2 class="section-title mb-4">Our Services</h2>
                        <div class="accordion" id="servicesAccordion">
                            <div class="accordion-item">
                                <h2 class="accordion-header" id="headingOne">
                                    <button class="accordion-button" type="button" data-bs-toggle="collapse" data-bs-target="#collapseOne">
                                        Short & Long Term Rentals
                                    </button>
                                </h2>
                                <div id="collapseOne" class="accordion-collapse collapse show" data-bs-parent="#servicesAccordion">
                                    <div class="accordion-body">
                                        Whether you need a car for a day, a week, or several months, we have flexible rental options to suit your needs.
                                    </div>
                                </div>
                            </div>
                            <div class="accordion-item">
                                <h2 class="accordion-header" id="headingTwo">
                                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseTwo">
                                        Airport Pickup & Drop-off
                                    </button>
                                </h2>
                                <div id="collapseTwo" class="accordion-collapse collapse" data-bs-parent="#servicesAccordion">
                                    <div class="accordion-body">
                                        Convenient airport services with vehicles ready upon your arrival and easy return before your departure.
                                    </div>
                                </div>
                            </div>
                            <div class="accordion-item">
                                <h2 class="accordion-header" id="headingThree">
                                    <button class="accordion-button collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#collapseThree">
                                        Corporate Rentals
                                    </button>
                                </h2>
                                <div id="collapseThree" class="accordion-collapse collapse" data-bs-parent="#servicesAccordion">
                                    <div class="accordion-body">
                                        Special rates and services for business clients with multiple vehicles and extended rental periods.
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-6 col-12 mt-4 mt-lg-0">
                        <div class="search-form">
                            <h3 class="mb-4">Quick Booking</h3>
                            <form>
                                <div class="mb-3">
                                    <label class="form-label">Pick-up Location</label>
                                    <input type="text" class="form-control" placeholder="Enter location">
                                </div>
                                <div class="row mb-3">
                                    <div class="col-md-6">
                                        <label class="form-label">Pick-up Date</label>
                                        <input type="date" class="form-control">
                                    </div>
                                    <div class="col-md-6">
                                        <label class="form-label">Return Date</label>
                                        <input type="date" class="form-control">
                                    </div>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">Car Type</label>
                                    <select class="form-select">
                                        <option selected>Select car type</option>
                                        <option>Economy</option>
                                        <option>Compact</option>
                                        <option>SUV</option>
                                        <option>Luxury</option>
                                    </select>
                                </div>
                                <button type="submit" class="custom-btn btn w-100">Check Availability</button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section class="section-padding section-bg" id="testimonials">
            <div class="container">
                <div class="row">
                    <div class="col-lg-8 col-12 mx-auto">
                        <h2 class="text-center mb-5">What Our Customers Say</h2>
                        <div id="testimonialCarousel" class="carousel carousel-fade slide" data-bs-ride="carousel">
                            <div class="carousel-inner">
                                <div class="carousel-item active">
                                    <div class="carousel-caption">
                                        <h4 class="carousel-title">"The best car rental experience I've ever had. The vehicle was clean, well-maintained, and the process was seamless."</h4>
                                        <small class="carousel-name"><span class="carousel-name-title">Sarah Johnson</span>, Business Traveler</small>
                                    </div>
                                </div>
                                <div class="carousel-item">
                                    <div class="carousel-caption">
                                        <h4 class="carousel-title">"I rented a car for my family vacation and everything was perfect. Great prices and excellent customer service!"</h4>
                                        <small class="carousel-name"><span class="carousel-name-title">Michael Chen</span>, Family Vacation</small>
                                    </div>
                                </div>
                                <div class="carousel-item">
                                    <div class="carousel-caption">
                                        <h4 class="carousel-title">"As a frequent business traveler, I appreciate DriveEasy's reliability and professional service. Highly recommended!"</h4>
                                        <small class="carousel-name"><span class="carousel-name-title">Jessica Williams</span>, Corporate Client</small>
                                    </div>
                                </div>
                            </div>
                            <button class="carousel-control-prev" type="button" data-bs-target="#testimonialCarousel" data-bs-slide="prev">
                                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                                <span class="visually-hidden">Previous</span>
                            </button>
                            <button class="carousel-control-next" type="button" data-bs-target="#testimonialCarousel" data-bs-slide="next">
                                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                                <span class="visually-hidden">Next</span>
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <section class="section-padding" id="contact">
            <div class="container">
                <div class="row">
                    <div class="col-lg-4 col-12 mb-5 mb-lg-0">
                        <div class="contact-info-wrap">
                            <h2 class="mb-4">Get in Touch</h2>
                            <div class="contact-info">
                                <h5 class="mb-3">Contact Information</h5>
                                <p class="d-flex mb-2">
                                    <i class="bi-geo-alt me-2"></i>
                                    123 Drive Street, Auto City, AC 12345
                                </p>
                                <p class="d-flex mb-2">
                                    <i class="bi-telephone me-2"></i>
                                    <a href="tel:1-800-DRIVE-EASY">
                                        1-800-DRIVE-EASY
                                    </a>
                                </p>
                                <p class="d-flex mb-2">
                                    <i class="bi-envelope me-2"></i>
                                    <a href="mailto:info@driveeasy.com">
                                        info@driveeasy.com
                                    </a>
                                </p>
                                <a href="#" class="custom-btn btn mt-3">Get Directions</a>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-7 col-12 ms-auto">
                        <form class="custom-form contact-form">
                            <h2 class="mb-4">Contact Us</h2>
                            <div class="row">
                                <div class="col-lg-6 col-md-6 col-12">
                                    <input type="text" name="first-name" class="form-control" placeholder="First Name" required>
                                </div>
                                <div class="col-lg-6 col-md-6 col-12">
                                    <input type="text" name="last-name" class="form-control" placeholder="Last Name" required>
                                </div>
                            </div>
                            <input type="email" name="email" class="form-control mt-3" placeholder="Email Address" required>
                            <textarea name="message" rows="5" class="form-control mt-3" placeholder="Your Message"></textarea>
                            <button type="submit" class="custom-btn btn mt-4">Send Message</button>
                       </form>
                    </div>
                </div>
            </div>
        </section>
    </main>

</asp:Content>

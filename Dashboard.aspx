<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="CarRentingSystems.WebForm4" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script>
        // Add interactivity to dashboard cards
        document.addEventListener('DOMContentLoaded', function () {
            const cards = document.querySelectorAll('.dashboard-card');
            cards.forEach(card => {
                card.addEventListener('click', function () {
                    const cardTitle = this.querySelector('.card-title').textContent;
                    if (cardTitle === 'Log Out') {
                        if (confirm('Are you sure you want to log out?')) {
                            alert('You have been logged out successfully.');
                            // In a real application, this would redirect to login page
                        }
                    } else {
                        let url = '';
                        switch (cardTitle) {
                            case 'Available Cars':
                                url = 'Cars.aspx';
                                break;
                            case 'Rentals':
                                url = 'bookCars.aspx';
                                break;
                            case 'Driver Licenses':
                                url = 'licenseUpload.aspx';
                                break;
                            case 'Bank Details':
                                url = 'BankDetails.aspx';
                                break;
                            case 'Company Ratings':
                                url = 'Ratings.aspx';
                                break;
                            default:
                                break;
                        }
                        if (url !== '') {
                            window.location.href = url;
                        } else {
                            alert(`Navigating to: ${cardTitle}`);
                            // In a real application, this would navigate to the respective page
                        }
                    }
                });
            });
            // Update card counts with animation
            const cardCounts = document.querySelectorAll('.card-count');
            cardCounts.forEach(count => {
                const target = parseInt(count.textContent);
                let current = 0;
                const increment = target / 50;
                const timer = setInterval(() => {
                    current += increment;
                    if (current >= target) {
                        count.textContent = target;
                        clearInterval(timer);
                    } else {
                        count.textContent = Math.floor(current);
                    }
                }, 30);
            });
        });

    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="center">
    <div class="main-content">
        <!-- Header -->
        <div class="header" style="text-align: center;">
            <div class="user-info">
                <div class="user-avatar">JD</div>
                <div class="user-details">
                    <asp:Label ID="UserNameLabel" runat="server"></asp:Label>
                    <p>Premium Member</p>
                </div>
            </div>
            <div>
                <asp:Label ID="LastLoginLabel" runat="server" CssClass="badge bg-primary"></asp:Label>
            </div>
        </div>
        <!-- Dashboard Cards -->
        <div class="dashboard-cards" style="justify-content: center;">
            <!-- Available Cars Card -->
            <div class="dashboard-card cars">
                <div class="card-header">
                    <div class="card-icon cars">
                        <i class="bi bi-car-front"></i>
                    </div>
                    <div class="card-count" id="AvailableCarsCount" runat="server">0</div>
                </div>
                <h3 class="card-title">Available Cars</h3>
                <p class="card-description">Browse our fleet of premium vehicles available for rental</p>

            </div>
            <!-- Rentals Card -->
            <div class="dashboard-card rentals">
                <div class="card-header">
                    <div class="card-icon rentals">
                        <i class="bi bi-calendar-check"></i>
                    </div>
                    <div class="card-count" id="RentalsCount" runat="server">0</div>
                </div>
                <h3 class="card-title">Rentals</h3>
                <p class="card-description">View your current and past rental history and bookings</p>
            </div>
            <!-- Driver Licenses Card -->
            <div class="dashboard-card licenses">
                <div class="card-header">
                    <div class="card-icon licenses">
                        <i class="bi bi-person-badge"></i>
                    </div>
                    <div class="card-count" id="DriverLicensesCount" runat="server">0</div>
                </div>
                <h3 class="card-title">Driver Licenses</h3>
                <p class="card-description">Manage your driver's license information and upload documents</p>
            </div>
            <!-- Bank Details Card -->
            <div class="dashboard-card bank">
                <div class="card-header">
                    <div class="card-icon bank">
                        <i class="bi bi-credit-card"></i>
                    </div>
                    <div class="card-count" id="BankDetailsCount" runat="server">0</div>
                </div>
                <h3 class="card-title">Bank Details</h3>
                <p class="card-description">View and update your payment methods and billing information</p>
            </div>
            <!-- Company Ratings Card -->
            <div class="dashboard-card ratings">
                <div class="card-header">
                    <div class="card-icon ratings">
                        <i class="bi bi-star"></i>
                    </div>
                    <div class="card-count" id="CompanyRatingsCount" runat="server">0</div>
                </div>
                <h3 class="card-title">Company Ratings</h3>
                <p class="card-description">See our company ratings and leave your feedback</p>
            </div>
            <!-- Log Out Card -->
            <div class="dashboard-card logout">
                <div class="card-header">
                    <div class="card-icon logout">
                        <i class="bi bi-box-arrow-right"></i>
                    </div>
                </div>
                <h3 class="card-title">Log Out</h3>
                <p class="card-description">Securely log out of your account</p>
            </div>
        </div>
<%--        <!-- Recent Activity Section -->
        <div class="recent-activity" style="text-align: center;">
            <h3 class="section-title">Recent Activity</h3>
            <asp:Repeater ID="RecentActivityRepeater" runat="server">
                <HeaderTemplate>
                    <ul class="activity-list" style="list-style: none; padding: 0; margin: 0;">
                </HeaderTemplate>
                <ItemTemplate>
                    <li class="activity-item" style="padding: 10px; border-bottom: 1px solid #ccc;">
                       <div class="activity-icon">
    <i class='<%# GetActivityIcon(DataBinder.Eval(Container.DataItem, "ActivityType").ToString()) %>'></i>
</div>
<div class="activity-content">
    <h5><%# DataBinder.Eval(Container.DataItem, "ActivityTitle") %></h5>
    <p><%# DataBinder.Eval(Container.DataItem, "ActivityDescription") %></p>
</div>
<div class="activity-time"><%# GetActivityTime(DataBinder.Eval(Container.DataItem, "ActivityDate").ToString()) %></div>
                    </li>
                </ItemTemplate>
                <FooterTemplate>
                    </ul>
                </FooterTemplate>
            </asp:Repeater>--%>
        </div>
    </div>
</div>

</asp:Content>

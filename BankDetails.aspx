<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="BankDetails.aspx.cs" Inherits="CarRentingSystems.WebForm9" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
      <!-- Header -->
    <div class="header">
        <div class="container-main">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h1><i class="bi bi-credit-card me-2"></i>Bank Details Management</h1>
                    <p class="mb-0">Securely manage your payment methods and billing information</p>
                </div>
                <div>
                    <a href="dashboard.html" class="btn btn-light"><i class="bi bi-arrow-left me-2"></i>Back to Dashboard</a>
                </div>
            </div>
        </div>
    </div>

    <div class="container-main">
        <!-- Alert Messages -->
        <div class="alert alert-info alert-custom">
            <i class="bi bi-shield-check me-2"></i>
            <strong>Security Notice:</strong> Your bank details are encrypted and stored securely. We never store your CVV code.
        </div>

        <!-- Tabs Navigation -->
        <ul class="nav nav-tabs nav-tabs-custom" id="bankTabs" role="tablist">
            <li class="nav-item" role="presentation">
                <button class="nav-link active" id="add-tab" data-bs-toggle="tab" data-bs-target="#add" type="button" role="tab">
                    <i class="bi bi-plus-circle me-2"></i>Add Payment Method
                </button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="manage-tab" data-bs-toggle="tab" data-bs-target="#manage" type="button" role="tab">
                    <i class="bi bi-wallet2 me-2"></i>Manage Payment Methods
                </button>
            </li>
        </ul>

        <div class="tab-content" id="bankTabsContent">
            <!-- Add Payment Method Tab -->
            <div class="tab-pane fade show active" id="add" role="tabpanel">
                <div class="form-container">
                    <h3 class="form-title">Add New Payment Method</h3>
                    
                    <!-- Payment Method Selection -->
                    <div class="form-section">
                        <h4 class="section-title"><i class="bi bi-credit-card"></i>Payment Method</h4>
                        <div class="payment-methods">
                            <div class="payment-method active" id="creditCardOption">
                                <div class="payment-icon">
                                    <i class="bi bi-credit-card"></i>
                                </div>
                                <h5>Credit/Debit Card</h5>
                                <p class="text-muted">Visa, Mastercard, American Express</p>
                            </div>
                            <div class="payment-method" id="bankAccountOption">
                                <div class="payment-icon">
                                    <i class="bi bi-bank"></i>
                                </div>
                                <h5>Bank Account</h5>
                                <p class="text-muted">Direct bank transfer</p>
                            </div>
                        </div>
                    </div>

                    <!-- Credit Card Form -->
                    <form id="creditCardForm">
                        <!-- Card Preview -->
                        <div class="form-section">
                            <h4 class="section-title"><i class="bi bi-eye"></i>Card Preview</h4>
                            <div class="bank-card-preview">
                                <div class="bank-card-header">
                                    <div class="bank-logo" id="previewBankName">Your Bank</div>
                                    <div class="card-type" id="previewCardType">
                                        <i class="bi bi-credit-card"></i>
                                    </div>
                                </div>
                                <div class="card-number" id="previewCardNumber">**** **** **** ****</div>
                                <div class="card-details">
                                    <div class="card-holder">
                                        <div class="card-label">CARD HOLDER</div>
                                        <div class="card-value" id="previewCardHolder">Your Name</div>
                                    </div>
                                    <div class="card-expiry">
                                        <div class="card-label">EXPIRES</div>
                                        <div class="card-value" id="previewExpiry">MM/YY</div>
                                    </div>
                                </div>
                                <div class="card-icon">
                                    <i class="bi bi-shield-check"></i>
                                </div>
                            </div>
                        </div>

                        <!-- Bank Information Section -->
                        <div class="form-section">
                            <h4 class="section-title"><i class="bi bi-bank"></i>Bank Information</h4>
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="bankName" class="form-label required">Bank Name</label>
                                    <input type="text" class="form-control" id="bankName" name="bankName" required>
                                    <div class="form-text">The name of your bank or financial institution.</div>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label for="accountHolderName" class="form-label required">Account Holder Name</label>
                                    <input type="text" class="form-control" id="accountHolderName" name="accountHolderName" required>
                                    <div class="form-text">Name as it appears on your bank account.</div>
                                </div>
                            </div>
                        </div>

                        <!-- Card Details Section -->
                        <div class="form-section">
                            <h4 class="section-title"><i class="bi bi-credit-card"></i>Card Details</h4>
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="accountNumber" class="form-label required">Card Number</label>
                                    <input type="text" class="form-control" id="accountNumber" name="accountNumber" maxlength="19" required>
                                    <div class="form-text">16-digit card number without spaces.</div>
                                </div>
                                <div class="col-md-3 mb-3">
                                    <label for="expiryDate" class="form-label required">Expiry Date</label>
                                    <input type="text" class="form-control" id="expiryDate" name="expiryDate" placeholder="MM/YY" maxlength="5" required>
                                </div>
                                <div class="col-md-3 mb-3">
                                    <label for="cvv" class="form-label required">CVV</label>
                                    <input type="password" class="form-control" id="cvv" name="cvv" maxlength="4" required>
                                    <div class="form-text">3 or 4-digit security code.</div>
                                </div>
                            </div>
                        </div>

                        <!-- Security Notice -->
                        <div class="security-note">
                            <i class="bi bi-shield-lock"></i>
                            <strong>Your data is protected:</strong> We use industry-standard encryption to protect your financial information. 
                            Your CVV is never stored in our systems.
                        </div>

                        <!-- Submit Section -->
                        <div class="form-section">
                            <div class="d-flex justify-content-between">
                                <button type="button" class="btn btn-outline btn-custom" id="cancelBtn">
                                    <i class="bi bi-x-circle me-2"></i>Cancel
                                </button>
                                <div>
                                    <button type="submit" class="btn btn-success btn-custom">
                                        <i class="bi bi-check-circle me-2"></i>Add Payment Method
                                    </button>
                                </div>
                            </div>
                        </div>
                    </form>

                    <!-- Bank Account Form (Hidden by Default) -->
                    <form id="bankAccountForm" style="display: none;">
                        <!-- Bank Account Information -->
                        <div class="form-section">
                            <h4 class="section-title"><i class="bi bi-bank"></i>Bank Account Information</h4>
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="bankNameAccount" class="form-label required">Bank Name</label>
                                    <input type="text" class="form-control" id="bankNameAccount" name="bankNameAccount" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label for="accountHolderNameAccount" class="form-label required">Account Holder Name</label>
                                    <input type="text" class="form-control" id="accountHolderNameAccount" name="accountHolderNameAccount" required>
                                </div>
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="accountNumberAccount" class="form-label required">Account Number</label>
                                    <input type="text" class="form-control" id="accountNumberAccount" name="accountNumberAccount" required>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label for="routingNumber" class="form-label required">Routing Number</label>
                                    <input type="text" class="form-control" id="routingNumber" name="routingNumber" required>
                                </div>
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="accountType" class="form-label required">Account Type</label>
                                    <select class="form-select" id="accountType" name="accountType" required>
                                        <option value="">Select Account Type</option>
                                        <option value="Checking">Checking</option>
                                        <option value="Savings">Savings</option>
                                    </select>
                                </div>
                            </div>
                        </div>

                        <!-- Submit Section -->
                        <div class="form-section">
                            <div class="d-flex justify-content-between">
                                <button type="button" class="btn btn-outline btn-custom" id="cancelBtnAccount">
                                    <i class="bi bi-x-circle me-2"></i>Cancel
                                </button>
                                <div>
                                    <button type="submit" class="btn btn-success btn-custom">
                                        <i class="bi bi-check-circle me-2"></i>Add Bank Account
                                    </button>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
            </div>

            <!-- Manage Payment Methods Tab -->
            <div class="tab-pane fade" id="manage" role="tabpanel">
                <div class="form-container">
                    <h3 class="form-title">Your Payment Methods</h3>
                    
                    <!-- Payment Method Cards -->
                    <div class="bank-account-card">
                        <div class="bank-account-header">
                            <div class="bank-name">Chase Bank</div>
                            <div>
                                <span class="status-badge status-active">Active</span>
                            </div>
                        </div>
                        <div class="account-details">
                            <div class="detail-item">
                                <div class="detail-label">Account Holder</div>
                                <div class="detail-value">John Doe</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Card Number</div>
                                <div class="detail-value">**** **** **** 4532</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Expiry Date</div>
                                <div class="detail-value">08/25</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Added Date</div>
                                <div class="detail-value">March 15, 2023</div>
                            </div>
                        </div>
                        <div class="action-buttons">
                            <button class="btn btn-success btn-custom">
                                <i class="bi bi-pencil me-2"></i>Edit
                            </button>
                            <button class="btn btn-outline btn-custom">
                                <i class="bi bi-trash me-2"></i>Remove
                            </button>
                            <button class="btn btn-outline btn-custom">
                                <i class="bi bi-star me-2"></i>Set as Default
                            </button>
                        </div>
                    </div>
                    
                    <div class="bank-account-card">
                        <div class="bank-account-header">
                            <div class="bank-name">Bank of America</div>
                            <div>
                                <span class="status-badge status-inactive">Inactive</span>
                            </div>
                        </div>
                        <div class="account-details">
                            <div class="detail-item">
                                <div class="detail-label">Account Holder</div>
                                <div class="detail-value">John Doe</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Account Number</div>
                                <div class="detail-value">******7890</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Account Type</div>
                                <div class="detail-value">Checking</div>
                            </div>
                            <div class="detail-item">
                                <div class="detail-label">Added Date</div>
                                <div class="detail-value">January 10, 2023</div>
                            </div>
                        </div>
                        <div class="action-buttons">
                            <button class="btn btn-success btn-custom">
                                <i class="bi bi-pencil me-2"></i>Edit
                            </button>
                            <button class="btn btn-outline btn-custom">
                                <i class="bi bi-trash me-2"></i>Remove
                            </button>
                            <button class="btn btn-outline btn-custom">
                                <i class="bi bi-arrow-clockwise me-2"></i>Reactivate
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.2/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            // Payment method selection
            const creditCardOption = document.getElementById('creditCardOption');
            const bankAccountOption = document.getElementById('bankAccountOption');
            const creditCardForm = document.getElementById('creditCardForm');
            const bankAccountForm = document.getElementById('bankAccountForm');
            
            creditCardOption.addEventListener('click', function() {
                creditCardOption.classList.add('active');
                bankAccountOption.classList.remove('active');
                creditCardForm.style.display = 'block';
                bankAccountForm.style.display = 'none';
            });
            
            bankAccountOption.addEventListener('click', function() {
                bankAccountOption.classList.add('active');
                creditCardOption.classList.remove('active');
                bankAccountForm.style.display = 'block';
                creditCardForm.style.display = 'none';
            });
            
            // Card number formatting
            const accountNumberInput = document.getElementById('accountNumber');
            accountNumberInput.addEventListener('input', function() {
                // Remove all non-digit characters
                let value = this.value.replace(/\D/g, '');
                
                // Format as XXXX XXXX XXXX XXXX
                if (value.length > 0) {
                    value = value.match(/.{1,4}/g).join(' ');
                }
                
                this.value = value;
                
                // Update card preview
                updateCardPreview();
            });
            
            // Expiry date formatting
            const expiryDateInput = document.getElementById('expiryDate');
            expiryDateInput.addEventListener('input', function() {
                let value = this.value.replace(/\D/g, '');
                
                if (value.length >= 2) {
                    value = value.substring(0, 2) + '/' + value.substring(2, 4);
                }
                
                this.value = value;
                
                // Update card preview
                updateCardPreview();
            });
            
            // Account holder name update
            const accountHolderInput = document.getElementById('accountHolderName');
            accountHolderInput.addEventListener('input', updateCardPreview);
            
            // Bank name update
            const bankNameInput = document.getElementById('bankName');
            bankNameInput.addEventListener('input', updateCardPreview);
            
            // Update card preview function
            function updateCardPreview() {
                const cardNumber = document.getElementById('accountNumber').value || '**** **** **** ****';
                const cardHolder = document.getElementById('accountHolderName').value || 'Your Name';
                const expiry = document.getElementById('expiryDate').value || 'MM/YY';
                const bankName = document.getElementById('bankName').value || 'Your Bank';
                
                document.getElementById('previewCardNumber').textContent = cardNumber;
                document.getElementById('previewCardHolder').textContent = cardHolder.toUpperCase();
                document.getElementById('previewExpiry').textContent = expiry;
                document.getElementById('previewBankName').textContent = bankName;
                
                // Detect card type based on first digit
                const firstDigit = cardNumber.charAt(0);
                let cardType = 'bi-credit-card';
                
                if (firstDigit === '4') {
                    cardType = 'bi-credit-card text-primary';
                } else if (firstDigit === '5') {
                    cardType = 'bi-credit-card text-warning';
                } else if (firstDigit === '3') {
                    cardType = 'bi-credit-card text-success';
                }
                
                document.getElementById('previewCardType').innerHTML = `<i class="bi ${cardType}"></i>`;
            }
            
            // Form submission for credit card
            const creditCardFormElement = document.getElementById('creditCardForm');
            creditCardFormElement.addEventListener('submit', function(e) {
                e.preventDefault();
                
                // Basic validation
                const bankName = document.getElementById('bankName').value;
                const accountHolderName = document.getElementById('accountHolderName').value;
                const accountNumber = document.getElementById('accountNumber').value.replace(/\s/g, '');
                const expiryDate = document.getElementById('expiryDate').value;
                const cvv = document.getElementById('cvv').value;
                
                if (!bankName || !accountHolderName || !accountNumber || !expiryDate || !cvv) {
                    alert('Please fill in all required fields.');
                    return;
                }
                
                // Validate card number length (16 digits without spaces)
                if (accountNumber.length !== 16) {
                    alert('Please enter a valid 16-digit card number.');
                    return;
                }
                
                // Validate CVV length
                if (cvv.length < 3 || cvv.length > 4) {
                    alert('Please enter a valid CVV (3 or 4 digits).');
                    return;
                }
                
                // In a real application, this would submit to the server
                // For demonstration, we'll just show a success message
                alert('Your payment method has been added successfully!');
                
                // Reset form
                creditCardFormElement.reset();
                updateCardPreview();
            });
            
            // Form submission for bank account
            const bankAccountFormElement = document.getElementById('bankAccountForm');
            bankAccountFormElement.addEventListener('submit', function(e) {
                e.preventDefault();
                
                // Basic validation
                const bankName = document.getElementById('bankNameAccount').value;
                const accountHolderName = document.getElementById('accountHolderNameAccount').value;
                const accountNumber = document.getElementById('accountNumberAccount').value;
                const routingNumber = document.getElementById('routingNumber').value;
                const accountType = document.getElementById('accountType').value;
                
                if (!bankName || !accountHolderName || !accountNumber || !routingNumber || !accountType) {
                    alert('Please fill in all required fields.');
                    return;
                }
                
                // Validate routing number length (9 digits)
                if (routingNumber.length !== 9) {
                    alert('Please enter a valid 9-digit routing number.');
                    return;
                }
                
                // In a real application, this would submit to the server
                alert('Your bank account has been added successfully!');
                
                // Reset form
                bankAccountFormElement.reset();
            });
            
            // Cancel buttons
            document.getElementById('cancelBtn').addEventListener('click', function() {
                if (confirm('Are you sure you want to cancel? Any unsaved changes will be lost.')) {
                    creditCardFormElement.reset();
                    updateCardPreview();
                }
            });
            
            document.getElementById('cancelBtnAccount').addEventListener('click', function() {
                if (confirm('Are you sure you want to cancel? Any unsaved changes will be lost.')) {
                    bankAccountFormElement.reset();
                }
            });
        });
    </script>
</asp:Content>

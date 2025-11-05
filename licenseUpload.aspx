<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="licenseUpload.aspx.cs" Inherits="CarRentingSystems.WebForm5" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script>
        function previewImage(event, previewId) {
            const file = event.target.files[0];
            const preview = document.getElementById(previewId);
            const reader = new FileReader();

            reader.onload = function () {
                preview.src = reader.result;
                preview.style.display = 'block';
            }

            if (file) {
                reader.readAsDataURL(file);
            }
        }
</script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Header -->
    <div class="header">
        <div class="container-main">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h1><i class="bi bi-person-badge me-2"></i>Driver License Management</h1>
                    <p class="mb-0">Manage your driver's license information and documents</p>
                </div>
                <div>
                </div>
            </div>
        </div>
    </div>
    <div class="container-main">
        <!-- Alert Messages -->
        <div class="alert alert-info alert-custom">
            <i class="bi bi-info-circle me-2"></i>
            <strong>Information:</strong> Please ensure your driver's license is valid and not expired. Upload a clear image of both sides of your license.
        </div>
        <!-- Tabs Navigation -->
        <ul class="nav nav-tabs nav-tabs-custom" id="licenseTabs" role="tablist">
            <li class="nav-item" role="presentation">
                <button class="nav-link active" id="add-tab" data-bs-toggle="tab" data-bs-target="#add" type="button" role="tab">
                    <i class="bi bi-plus-circle me-2"></i>Add New License
                </button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="manage-tab" data-bs-toggle="tab" data-bs-target="#manage" type="button" role="tab">
                    <i class="bi bi-list-check me-2"></i>Manage Licenses
                </button>
            </li>
        </ul>
        <div class="tab-content" id="licenseTabsContent">
            <!-- Add New License Tab -->
            <div class="tab-pane show active" id="add" role="tabpanel">
                <div class="form-container">
                    <h3 class="form-title">Add New Driver License</h3>
                    <form>
                        <!-- License Information Section -->
                        <div class="form-section">
                            <h4 class="section-title"><i class="bi bi-card-text"></i>License Information</h4>
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="licenseNumber" class="form-label required">License Number</label>
                                    <input type="text" class="form-control" id="licenseNumber" name="licenseNumber" required>
                                    <div class="form-text">Enter your driver's license number exactly as it appears on your license.</div>
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label for="expiryDate" class="form-label required">Expiry Date</label>
                                    <input type="date" class="form-control" id="expiryDate" name="expiryDate" required>
                                    <div class="form-text">The expiration date of your driver's license.</div>
                                </div>
                            </div>
                        </div>
                        <!-- License Image Upload Section -->
                        <div class="form-section">
                            <h4 class="section-title"><i class="bi bi-cloud-upload"></i>License Image Upload</h4>
                            <div class="alert alert-warning alert-custom">
                                <i class="bi bi-exclamation-triangle me-2"></i>
                                <strong>Important:</strong> Please upload a clear, high-quality image of both the front and back of your driver's license. The image must be in JPG, PNG, or PDF format and not exceed 5MB in size.
                            </div>
<div class="row">
    <div class="col-md-6 mb-4">
        <label class="form-label required">Front of License</label>
        <div class="upload-area">
            <input type="file" id="frontImage" name="frontImage" accept="image/*,.pdf" style="opacity: 0; position: absolute; z-index: 1; width: 100%; height: 100%;" onchange="document.getElementById('frontFileName').innerText = this.files[0].name">
            <div class="upload-button">Browse Files</div>
            <span id="frontFileName" style="margin-left: 10px; color: #000;"></span>
            <img id="frontPreview" src="" alt="Front Image Preview" style="max-width: 100%; display: none; margin-top: 10px;">
        </div>
    </div>
    <div class="col-md-6 mb-4">
        <label class="form-label required">Back of License</label>
        <div class="upload-area">
            <input type="file" id="backImage" name="backImage" accept="image/*,.pdf" style="opacity: 0; position: absolute; z-index: 1; width: 100%; height: 100%;" onchange="document.getElementById('backFileName').innerText = this.files[0].name">
            <div class="upload-button">Browse Files</div>
            <span id="backFileName" style="margin-left: 10px;"></span>
            <img id="backPreview" src="" alt="Back Image Preview" style="max-width: 100%; display: none; margin-top: 10px;">
        </div>
    </div>
</div>

</div>
                        <!-- Submit Section -->
                        <div class="form-section">
                            <div class="d-flex justify-content-between">
                             <a href="Dashboard.aspx" class="btn btn-outline-secondary"><i class="bi bi-arrow-left me-2"></i>Back to Dashboard</a>
                                <div>
                                    <button type="button" class="btn btn-outline btn-custom me-2">
                                        <i class="bi bi-x-circle me-2"></i>Cancel
                                    </button>
                                    <button type="submit" class="btn btn-primary btn-custom">
                                        <i class="bi bi-check-circle me-2"></i>Submit License
                                    </button>
                                </div>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
            <!-- Manage Licenses Tab -->
            <div class="tab-pane" id="manage" role="tabpanel">
                <div class="form-container">
                    <h3 class="form-title">Your Driver Licenses</h3>
                    <!-- License Cards -->
                </div>
            </div>
        </div>
    </div>

    <script>
        function previewImage(event, previewId) {
            const file = event.target.files[0];
            const preview = document.getElementById(previewId);
            const reader = new FileReader();

            reader.onload = function () {
                preview.src = reader.result;
                preview.style.display = 'block';
            }

            if (file) {
                reader.readAsDataURL(file);
            }
        }
</script>

</asp:Content>

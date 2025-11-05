<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="CarRentingSystems.WebForm2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
        <div class="container mt-5">
            <div class="row justify-content-center">
                <div class="col-md-6">
                    <div class="card">
                        <div class="card-header">
                            <h3>Sign Up</h3>
                        </div>
                        <div class="card-body">
                            <div class="mb-3">
                                <label for="FirstNameTextBox" class="form-label">First Name:</label>
                                <asp:TextBox ID="FirstNameTextBox" runat="server" CssClass="form-control" required></asp:TextBox>
                            </div>
                            <div class="mb-3">
                                <label for="LastNameTextBox" class="form-label">Last Name:</label>
                                <asp:TextBox ID="LastNameTextBox" runat="server" CssClass="form-control" required></asp:TextBox>
                            </div>
                            <div class="mb-3">
                                <label for="EmailTextBox" class="form-label">Email:</label>
                                <asp:TextBox ID="EmailTextBox" runat="server" CssClass="form-control" TextMode="Email" required></asp:TextBox>
                            </div>
                            <div class="mb-3">
                                <label for="PhoneNumberTextBox" class="form-label">Phone Number:</label>
                                <asp:TextBox ID="PhoneNumberTextBox" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="mb-3">
                                <label for="DateOfBirthTextBox" class="form-label">Date of Birth:</label>
                                <asp:TextBox ID="DateOfBirthTextBox" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                            </div>
                            <div class="mb-3">
                                <label for="PasswordTextBox" class="form-label">Password:</label>
                                <asp:TextBox ID="PasswordTextBox" runat="server" CssClass="form-control" TextMode="Password" required></asp:TextBox>
                            </div>
                            <div class="mb-3">
                                <label for="ConfirmPasswordTextBox" class="form-label">Confirm Password:</label>
                                <asp:TextBox ID="ConfirmPasswordTextBox" runat="server" CssClass="form-control" TextMode="Password" required></asp:TextBox>
                            </div>
                            <asp:Button ID="SignUpButton" runat="server" Text="Sign Up" CssClass="btn btn-primary w-100"/>
                            <asp:Label ID="ErrorLabel" runat="server" CssClass="text-danger"></asp:Label>
                            <asp:Label ID="SuccessLabel" runat="server" CssClass="text-success"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>
        </div>
</asp:Content>

<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="CarRentingSystems.WebForm3" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-4">
                <div class="card">
                    <div class="card-header text-center">
                        <h3>Login</h3>
                    </div>
                    <div class="card-body">
                        <div class="mb-3">
                            <asp:Label ID="EmailLabel" runat="server" AssociatedControlID="EmailTextBox" CssClass="form-label">Email:</asp:Label>
                            <asp:TextBox ID="EmailTextBox" runat="server" CssClass="form-control" TextMode="Email" required></asp:TextBox>
                        </div>
                        <div class="mb-3">
                            <asp:Label ID="PasswordLabel" runat="server" AssociatedControlID="PasswordTextBox" CssClass="form-label">Password:</asp:Label>
                            <asp:TextBox ID="PasswordTextBox" runat="server" CssClass="form-control" TextMode="Password" required></asp:TextBox>
                        </div>
                        <div class="mb-3 form-check">
                            <asp:CheckBox ID="RememberMeCheckBox" runat="server" CssClass="form-check-input" />
                            <asp:Label ID="RememberMeLabel" runat="server" AssociatedControlID="RememberMeCheckBox" CssClass="form-check-label">Remember me</asp:Label>
                        </div>
                        <asp:LinkButton ID="ForgotPasswordLinkButton" runat="server" CssClass="text-decoration-none" PostBackUrl="~/ForgotPassword.aspx">Forgot password?</asp:LinkButton><br />
                        <asp:Button ID="LoginButton" runat="server" Text="Login" CssClass="btn btn-primary w-100" />
                        <div class="d-flex justify-content-between mt-3">
                            <asp:LinkButton ID="SignUpLinkButton" runat="server" CssClass="text-decoration-none" PostBackUrl="~/Register.aspx">Don't have an account? Sign up</asp:LinkButton>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

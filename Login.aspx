<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="MatrimonyWebsite.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="max-width: 400px; margin: 50px auto;">
        <div class="card">
            <h2 style="text-align: center;">Login</h2>
            
            <asp:Label ID="lblMessage" runat="server" ForeColor="Green"></asp:Label>
            <asp:Label ID="lblError" runat="server" ForeColor="Red"></asp:Label>
            
            <div style="margin: 20px 0;">
                <label>Email:</label><br />
                <asp:TextBox ID="txtEmail" runat="server" Width="100%" style="padding: 10px; border: 1px solid #ddd; border-radius: 4px;"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div style="margin: 20px 0;">
                <label>Password:</label><br />
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" Width="100%" style="padding: 10px; border: 1px solid #ddd; border-radius: 4px;"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div style="margin: 25px 0; text-align: center;">
                <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn" OnClick="btnLogin_Click" style="width: 100%; font-size: 16px;" />
            </div>

            <div style="text-align: center;">
                <p>Don't have an account? <a href="Register.aspx">Register here</a></p>
            </div>
        </div>
    </div>
</asp:Content>
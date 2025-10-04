<%@ Page Title="Register" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="MatrimonyWebsite.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="max-width: 500px; margin: 0 auto;">
        <div class="card">
            <h2>Create Your Profile</h2>
            <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label>
            
            <div style="margin: 15px 0;">
                <label>Email:</label><br />
                <asp:TextBox ID="txtEmail" runat="server" Width="100%" style="padding: 8px; border: 1px solid #ddd; border-radius: 4px;"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div style="margin: 15px 0;">
                <label>Password:</label><br />
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" Width="100%" style="padding: 8px; border: 1px solid #ddd; border-radius: 4px;"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div style="margin: 15px 0;">
                <label>Full Name:</label><br />
                <asp:TextBox ID="txtName" runat="server" Width="100%" style="padding: 8px; border: 1px solid #ddd; border-radius: 4px;"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="Name is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div style="margin: 15px 0;">
                <label>Age:</label><br />
                <asp:TextBox ID="txtAge" runat="server" Width="100%" style="padding: 8px; border: 1px solid #ddd; border-radius: 4px;"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvAge" runat="server" ControlToValidate="txtAge" ErrorMessage="Age is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:RangeValidator ID="rvAge" runat="server" ControlToValidate="txtAge" MinimumValue="18" MaximumValue="80" Type="Integer" ErrorMessage="Age must be between 18-80" ForeColor="Red" Display="Dynamic"></asp:RangeValidator>
            </div>

            <div style="margin: 15px 0;">
                <label>Gender:</label><br />
                <asp:DropDownList ID="ddlGender" runat="server" Width="100%" style="padding: 8px; border: 1px solid #ddd; border-radius: 4px;">
                    <asp:ListItem Value="">Select Gender</asp:ListItem>
                    <asp:ListItem Value="Male">Male</asp:ListItem>
                    <asp:ListItem Value="Female">Female</asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvGender" runat="server" ControlToValidate="ddlGender" ErrorMessage="Please select gender" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div style="margin: 15px 0;">
                <label>City:</label><br />
                <asp:TextBox ID="txtCity" runat="server" Width="100%" style="padding: 8px; border: 1px solid #ddd; border-radius: 4px;"></asp:TextBox>
            </div>

            <div style="margin: 15px 0;">
                <label>Occupation:</label><br />
                <asp:TextBox ID="txtOccupation" runat="server" Width="100%" style="padding: 8px; border: 1px solid #ddd; border-radius: 4px;"></asp:TextBox>
            </div>

            <div style="margin: 15px 0;">
                <label>About Me:</label><br />
                <asp:TextBox ID="txtAboutMe" runat="server" TextMode="MultiLine" Rows="4" Width="100%" style="padding: 8px; border: 1px solid #ddd; border-radius: 4px;"></asp:TextBox>
            </div>

            <div style="margin: 15px 0;">
                <label>Profile Image:</label><br />
                <asp:FileUpload ID="fuProfileImage" runat="server" Width="100%" />
            </div>

            <div style="margin: 20px 0; text-align: center;">
                <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn" OnClick="btnRegister_Click" />
            </div>

            <div style="text-align: center;">
                <p>Already have an account? <a href="Login.aspx">Login here</a></p>
            </div>
        </div>
    </div>
</asp:Content>
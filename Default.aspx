<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="MatrimonyWebsite.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="text-align: center; padding: 50px 0;">
        <h1>Welcome to VivahaSetu</h1>
        <p style="font-size: 18px; color: #666;">Find your perfect life partner</p>
        <br />
        <a href="Register.aspx" class="btn" style="margin: 10px;">Register Free</a>
        <a href="Search.aspx" class="btn" style="margin: 10px;">Search Profiles</a>
    </div>

    <div style="display: flex; flex-wrap: wrap; gap: 20px; margin-top: 40px;">
        <div class="card" style="flex: 1; min-width: 300px;">
            <h3>🔍 Advanced Search</h3>
            <p>Search profiles by age, city, occupation and more filters</p>
        </div>
        <div class="card" style="flex: 1; min-width: 300px;">
            <h3>🔒 Secure & Private</h3>
            <p>Your privacy is our priority. Safe and secure platform</p>
        </div>
        <div class="card" style="flex: 1; min-width: 300px;">
            <h3>✅ Verified Profiles</h3>
            <p>All profiles are verified for authenticity</p>
        </div>
    </div>

    <div style="margin-top: 40px;">
        <h2>Recent Profiles</h2>
        <asp:Repeater ID="rptRecentProfiles" runat="server">
            <ItemTemplate>
                <div class="card" style="display: flex; align-items: center; margin: 10px 0;">
                    <div style="flex: 1;">
                        <h4><%# Eval("Name") %></h4>
                        <p><strong>Age:</strong> <%# Eval("Age") %> | <strong>City:</strong> <%# Eval("City") %> | <strong>Occupation:</strong> <%# Eval("Occupation") %></p>
                        <p><%# Eval("AboutMe") %></p>
                    </div>
                    <div>
                        <a href="Profile.aspx?id=<%# Eval("ProfileID") %>" class="btn">View Profile</a>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>
</asp:Content>
<%@ Page Title="Search Profiles" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Search.aspx.cs" Inherits="MatrimonyWebsite.Search" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Search Profiles</h2>
    
    <!-- Search Filters -->
    <div class="card">
        <h3>Search Filters</h3>
        <div style="display: flex; flex-wrap: wrap; gap: 20px; align-items: end;">
            <div>
                <label>Gender:</label><br />
                <asp:DropDownList ID="ddlGender" runat="server" style="padding: 5px;">
                    <asp:ListItem Value="">All</asp:ListItem>
                    <asp:ListItem Value="Male">Male</asp:ListItem>
                    <asp:ListItem Value="Female">Female</asp:ListItem>
                </asp:DropDownList>
            </div>
            
            <div>
                <label>Age From:</label><br />
                <asp:TextBox ID="txtAgeFrom" runat="server" Text="18" Width="60px" style="padding: 5px;"></asp:TextBox>
            </div>
            
            <div>
                <label>Age To:</label><br />
                <asp:TextBox ID="txtAgeTo" runat="server" Text="50" Width="60px" style="padding: 5px;"></asp:TextBox>
            </div>
            
            <div>
                <label>City:</label><br />
                <asp:TextBox ID="txtCity" runat="server" style="padding: 5px;"></asp:TextBox>
            </div>
            
            <div>
                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn" OnClick="btnSearch_Click" />
            </div>
        </div>
    </div>

    <!-- Search Results -->
    <div style="margin-top: 20px;">
        <h3>Search Results</h3>
        <asp:Label ID="lblResultCount" runat="server"></asp:Label>
        
        <asp:Repeater ID="rptSearchResults" runat="server">
            <ItemTemplate>
                <div class="card" style="display: flex; align-items: center; margin: 15px 0;">
                    <div style="margin-right: 20px;">
                           <%# Eval("ProfileImage") != DBNull.Value ? 
                            "<img src='" + Eval("ProfileImage") + "' width='80' height='80' style='border-radius: 50%; object-fit: cover;' />" : 
                            "<div style='width: 80px; height: 80px; border-radius: 50%; background: #ddd; display: flex; align-items: center; justify-content: center;'>No Photo</div>" %>
                    </div>
                    <div style="flex: 1;">
                        <h4><%# Eval("Name") %></h4>
                        <p><strong>Age:</strong> <%# Eval("Age") %> | <strong>Gender:</strong> <%# Eval("Gender") %> | <strong>City:</strong> <%# Eval("City") %></p>
                        <p><strong>Occupation:</strong> <%# Eval("Occupation") %></p>
                        <p><%# Eval("AboutMe") %></p>
                    </div>
                    <div>
                        <a href="Profile.aspx?id=<%# Eval("ProfileID") %>" class="btn">View Profile</a>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
        
        <asp:Label ID="lblNoResults" runat="server" Text="No profiles found." Visible="false" style="color: #666; font-style: italic;"></asp:Label>
    </div>
</asp:Content>
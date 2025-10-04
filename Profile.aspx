<%@ Page Title="Profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="MatrimonyWebsite.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Panel ID="pnlProfile" runat="server">
        <div style="display: flex; gap: 30px; flex-wrap: wrap;">
            <!-- Profile Image -->
            <div style="flex: 0 0 200px;">
                <asp:Image ID="imgProfile" runat="server" Width="200px" Height="250px" style="border-radius: 10px; object-fit: cover; border: 1px solid #ddd;" />
                <div style="text-align: center; margin-top: 10px;">
                    <asp:Button ID="btnSendInterest" runat="server" Text="Send Interest" CssClass="btn" OnClick="btnSendInterest_Click" />
                </div>
            </div>

            <!-- Profile Details -->
            <div style="flex: 1; min-width: 300px;">
                <div class="card">
                    <h2><asp:Label ID="lblName" runat="server"></asp:Label></h2>
                    
                    <div style="margin: 15px 0;">
                        <h3>Basic Information</h3>
                        <table style="width: 100%;">
                            <tr>
                                <td style="padding: 5px; width: 30%; font-weight: bold;">Age:</td>
                                <td style="padding: 5px;"><asp:Label ID="lblAge" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                <td style="padding: 5px; font-weight: bold;">Gender:</td>
                                <td style="padding: 5px;"><asp:Label ID="lblGender" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                <td style="padding: 5px; font-weight: bold;">City:</td>
                                <td style="padding: 5px;"><asp:Label ID="lblCity" runat="server"></asp:Label></td>
                            </tr>
                            <tr>
                                <td style="padding: 5px; font-weight: bold;">Occupation:</td>
                                <td style="padding: 5px;"><asp:Label ID="lblOccupation" runat="server"></asp:Label></td>
                            </tr>
                        </table>
                    </div>

                    <div style="margin: 20px 0;">
                        <h3>About Me</h3>
                        <p><asp:Label ID="lblAboutMe" runat="server"></asp:Label></p>
                    </div>

                    <div style="margin: 20px 0;">
                        <small style="color: #666;">
                            Profile ID: <asp:Label ID="lblProfileID" runat="server"></asp:Label> |
                            Created: <asp:Label ID="lblCreatedDate" runat="server"></asp:Label>
                        </small>
                    </div>
                </div>
            </div>
        </div>
    </asp:Panel>

    <asp:Panel ID="pnlNotFound" runat="server" Visible="false">
        <div class="card" style="text-align: center; color: #666;">
            <h3>Profile Not Found</h3>
            <p>The requested profile does not exist or has been removed.</p>
            <a href="Search.aspx" class="btn">Back to Search</a>
        </div>
    </asp:Panel>

    <asp:Label ID="lblMessage" runat="server" ForeColor="Green" style="display: block; margin: 20px 0; text-align: center;"></asp:Label>
    <asp:Label ID="lblError" runat="server" ForeColor="Red" style="display: block; margin: 20px 0; text-align: center;"></asp:Label>
</asp:Content>
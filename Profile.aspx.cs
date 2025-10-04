using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace MatrimonyWebsite
{
    public partial class Profile : System.Web.UI.Page
    {
        private int profileID;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["id"] != null && int.TryParse(Request.QueryString["id"], out profileID))
                {
                    LoadProfile(profileID);
                }
                else
                {
                    ShowProfileNotFound();
                }
            }
        }

        private void LoadProfile(int id)
        {
            try
            {
                string query = "SELECT * FROM Profiles WHERE ProfileID = @ProfileID";
                SqlParameter[] parameters = { new SqlParameter("@ProfileID", id) };

                DataTable dt = DataHelper.GetData(query, parameters);

                if (dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];

                    lblProfileID.Text = row["ProfileID"].ToString();
                    lblName.Text = row["Name"].ToString();
                    lblAge.Text = row["Age"].ToString();
                    lblGender.Text = row["Gender"].ToString();
                    lblCity.Text = row["City"].ToString() ?? "Not specified";
                    lblOccupation.Text = row["Occupation"].ToString() ?? "Not specified";
                    lblAboutMe.Text = row["AboutMe"].ToString() ?? "No description provided.";
                    lblCreatedDate.Text = Convert.ToDateTime(row["CreatedDate"]).ToString("MMM dd, yyyy");

                    // Profile Image
                    if (row["ProfileImage"] != DBNull.Value && !string.IsNullOrEmpty(row["ProfileImage"].ToString()))
                    {
                        imgProfile.ImageUrl = row["ProfileImage"].ToString();
                    }
                    else
                    {
                        imgProfile.ImageUrl = "~/Images/no-photo.png"; // Default image
                    }

                    // Hide Send Interest button if viewing own profile or not logged in
                    if (Session["ProfileID"] == null || Session["ProfileID"].ToString() == id.ToString())
                    {
                        btnSendInterest.Visible = false;
                    }

                    ViewState["ProfileID"] = id;
                }
                else
                {
                    ShowProfileNotFound();
                }
            }
            catch (Exception ex)
            {
                lblError.Text = "Error loading profile: " + ex.Message;
                ShowProfileNotFound();
            }
        }

        private void ShowProfileNotFound()
        {
            pnlProfile.Visible = false;
            pnlNotFound.Visible = true;
        }

        protected void btnSendInterest_Click(object sender, EventArgs e)
        {
            if (Session["ProfileID"] == null)
            {
                lblError.Text = "Please login to send interest.";
                return;
            }

            try
            {
                int senderProfileID = Convert.ToInt32(Session["ProfileID"]);
                int receiverProfileID = Convert.ToInt32(ViewState["ProfileID"]);

                // Check if interest already sent
                string checkQuery = "SELECT COUNT(*) FROM Interests WHERE SenderProfileID = @SenderID AND ReceiverProfileID = @ReceiverID";
                SqlParameter[] checkParams = {
                    new SqlParameter("@SenderID", senderProfileID),
                    new SqlParameter("@ReceiverID", receiverProfileID)
                };

                int existingCount = Convert.ToInt32(DataHelper.ExecuteScalar(checkQuery, checkParams));

                if (existingCount > 0)
                {
                    lblError.Text = "You have already sent interest to this profile.";
                    return;
                }

                // Create Interests table if it doesn't exist
                string createTableQuery = @"
                    IF NOT EXISTS (SELECT * FROM sysobjects WHERE name='Interests' AND xtype='U')
                    CREATE TABLE Interests (
                        InterestID int IDENTITY(1,1) PRIMARY KEY,
                        SenderProfileID int NOT NULL,
                        ReceiverProfileID int NOT NULL,
                        SentDate datetime DEFAULT GETDATE(),
                        Status nvarchar(20) DEFAULT 'Sent'
                    )";
                DataHelper.ExecuteNonQuery(createTableQuery);

                // Send interest
                string insertQuery = "INSERT INTO Interests (SenderProfileID, ReceiverProfileID) VALUES (@SenderID, @ReceiverID)";
                SqlParameter[] insertParams = {
                    new SqlParameter("@SenderID", senderProfileID),
                    new SqlParameter("@ReceiverID", receiverProfileID)
                };

                int result = DataHelper.ExecuteNonQuery(insertQuery, insertParams);

                if (result > 0)
                {
                    lblMessage.Text = "Interest sent successfully!";
                    btnSendInterest.Enabled = false;
                    btnSendInterest.Text = "Interest Sent";
                }
                else
                {
                    lblError.Text = "Failed to send interest. Please try again.";
                }
            }
            catch (Exception ex)
            {
                lblError.Text = "Error sending interest: " + ex.Message;
            }
        }
    }
}
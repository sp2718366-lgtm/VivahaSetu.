using System;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

namespace MatrimonyWebsite
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    // Check if email already exists
                    string checkEmailQuery = "SELECT COUNT(*) FROM Users WHERE Email = @Email";
                    SqlParameter[] checkParams = { new SqlParameter("@Email", txtEmail.Text.Trim()) };

                    int emailCount = Convert.ToInt32(DataHelper.ExecuteScalar(checkEmailQuery, checkParams));

                    if (emailCount > 0)
                    {
                        lblMessage.Text = "Email already exists. Please use a different email.";
                        return;
                    }

                    // Insert user
                    string insertUserQuery = "INSERT INTO Users (Email, Password) OUTPUT INSERTED.UserID VALUES (@Email, @Password)";
                    SqlParameter[] userParams = {
                        new SqlParameter("@Email", txtEmail.Text.Trim()),
                        new SqlParameter("@Password", txtPassword.Text.Trim()) // In real app, hash the password
                    };

                    int userID = Convert.ToInt32(DataHelper.ExecuteScalar(insertUserQuery, userParams));

                    // Handle image upload
                    string imagePath = null;
                    if (fuProfileImage.HasFile)
                    {
                        string fileName = userID + "_" + fuProfileImage.FileName;
                        string uploadPath = Server.MapPath("~/Images/") + fileName;

                        // Create directory if it doesn't exist
                        Directory.CreateDirectory(Server.MapPath("~/Images/"));

                        fuProfileImage.SaveAs(uploadPath);
                        imagePath = "~/Images/" + fileName;
                    }

                    // Insert profile
                    string insertProfileQuery = @"INSERT INTO Profiles (UserID, Name, Age, Gender, City, Occupation, AboutMe, ProfileImage) 
                                                VALUES (@UserID, @Name, @Age, @Gender, @City, @Occupation, @AboutMe, @ProfileImage)";

                    SqlParameter[] profileParams = {
                        new SqlParameter("@UserID", userID),
                        new SqlParameter("@Name", txtName.Text.Trim()),
                        new SqlParameter("@Age", Convert.ToInt32(txtAge.Text.Trim())),
                        new SqlParameter("@Gender", ddlGender.SelectedValue),
                        new SqlParameter("@City", txtCity.Text.Trim()),
                        new SqlParameter("@Occupation", txtOccupation.Text.Trim()),
                        new SqlParameter("@AboutMe", txtAboutMe.Text.Trim()),
                        new SqlParameter("@ProfileImage", (object)imagePath ?? DBNull.Value)
                    };

                    DataHelper.ExecuteNonQuery(insertProfileQuery, profileParams);

                    // Registration successful
                    Response.Redirect("Login.aspx?msg=Registration successful. Please login.");
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "Error occurred during registration: " + ex.Message;
                }
            }
        }
    }
}
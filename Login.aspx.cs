using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace MatrimonyWebsite
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["msg"] != null)
                {
                    lblMessage.Text = Request.QueryString["msg"];
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    string query = @"SELECT u.UserID, u.Email, p.ProfileID, p.Name 
                                   FROM Users u 
                                   LEFT JOIN Profiles p ON u.UserID = p.UserID 
                                   WHERE u.Email = @Email AND u.Password = @Password";

                    SqlParameter[] parameters = {
                        new SqlParameter("@Email", txtEmail.Text.Trim()),
                        new SqlParameter("@Password", txtPassword.Text.Trim())
                    };

                    DataTable dt = DataHelper.GetData(query, parameters);

                    if (dt.Rows.Count > 0)
                    {
                        // Login successful
                        Session["UserID"] = dt.Rows[0]["UserID"];
                        Session["Email"] = dt.Rows[0]["Email"];
                        Session["ProfileID"] = dt.Rows[0]["ProfileID"];
                        Session["Name"] = dt.Rows[0]["Name"];

                        Response.Redirect("Default.aspx");
                    }
                    else
                    {
                        lblError.Text = "Invalid email or password.";
                    }
                }
                catch (Exception ex)
                {
                    lblError.Text = "Login error: " + ex.Message;
                }
            }
        }
    }
}
using System;
using System.Data;
using System.Web.UI;

namespace MatrimonyWebsite
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadRecentProfiles();
            }
        }

        private void LoadRecentProfiles()
        {
            try
            {
                string query = "SELECT TOP 5 ProfileID, Name, Age, City, Occupation, AboutMe FROM Profiles ORDER BY CreatedDate DESC";
                DataTable dt = DataHelper.GetData(query);
                rptRecentProfiles.DataSource = dt;
                rptRecentProfiles.DataBind();
            }
            catch (Exception ex)
            {
                // Handle error - could log to file or show user-friendly message
                Response.Write("Error loading profiles: " + ex.Message);
            }
        }
    }
}
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;

namespace MatrimonyWebsite
{
    public partial class Search : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadAllProfiles();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            SearchProfiles();
        }

        private void LoadAllProfiles()
        {
            try
            {
                string query = "SELECT ProfileID, Name, Age, Gender, City, Occupation, AboutMe, ProfileImage FROM Profiles ORDER BY CreatedDate DESC";
                DataTable dt = DataHelper.GetData(query);
                BindSearchResults(dt);
            }
            catch (Exception ex)
            {
                lblResultCount.Text = "Error loading profiles: " + ex.Message;
            }
        }

        private void SearchProfiles()
        {
            try
            {
                StringBuilder query = new StringBuilder("SELECT ProfileID, Name, Age, Gender, City, Occupation, AboutMe, ProfileImage FROM Profiles WHERE 1=1");
                var parameters = new List<SqlParameter>();

                // Add filters based on user input
                if (!string.IsNullOrEmpty(ddlGender.SelectedValue))
                {
                    query.Append(" AND Gender = @Gender");
                    parameters.Add(new SqlParameter("@Gender", ddlGender.SelectedValue));
                }

                if (!string.IsNullOrEmpty(txtAgeFrom.Text.Trim()))
                {
                    query.Append(" AND Age >= @AgeFrom");
                    parameters.Add(new SqlParameter("@AgeFrom", Convert.ToInt32(txtAgeFrom.Text.Trim())));
                }

                if (!string.IsNullOrEmpty(txtAgeTo.Text.Trim()))
                {
                    query.Append(" AND Age <= @AgeTo");
                    parameters.Add(new SqlParameter("@AgeTo", Convert.ToInt32(txtAgeTo.Text.Trim())));
                }

                if (!string.IsNullOrEmpty(txtCity.Text.Trim()))
                {
                    query.Append(" AND City LIKE @City");
                    parameters.Add(new SqlParameter("@City", "%" + txtCity.Text.Trim() + "%"));
                }

                query.Append(" ORDER BY CreatedDate DESC");

                DataTable dt = DataHelper.GetData(query.ToString(), parameters.ToArray());
                BindSearchResults(dt);
            }
            catch (Exception ex)
            {
                lblResultCount.Text = "Search error: " + ex.Message;
            }
        }

        private void BindSearchResults(DataTable dt)
        {
            if (dt.Rows.Count > 0)
            {
                rptSearchResults.DataSource = dt;
                rptSearchResults.DataBind();
                lblResultCount.Text = dt.Rows.Count + " profile(s) found";
                lblNoResults.Visible = false;
                rptSearchResults.Visible = true;
            }
            else
            {
                rptSearchResults.Visible = false;
                lblNoResults.Visible = true;
                lblResultCount.Text = "0 profiles found";
            }
        }
    }
}
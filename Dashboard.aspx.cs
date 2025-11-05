using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CarRentingSystems
{
    //string strcon = ConfigurationManager.ConnectionStrings["con"].ConnectionString;
    public partial class WebForm4 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                LoadDashboardData();
            }
        }

        private void LoadDashboardData()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["con"].ConnectionString;

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();

                    // Get available cars count
                    string query = "SELECT COUNT(*) FROM Cars WHERE IsAvailable = 1";
                    SqlCommand command = new SqlCommand(query, connection);
                    object availableCarsCount = command.ExecuteScalar();
                    AvailableCarsCount.InnerText = availableCarsCount != null ? availableCarsCount.ToString() : "0";

                    // Get rentals count
                    query = "SELECT COUNT(*) FROM Rentals";
                    command = new SqlCommand(query, connection);
                    object rentalsCount = command.ExecuteScalar();
                    RentalsCount.InnerText = rentalsCount != null ? rentalsCount.ToString() : "0";

                    // Get driver licenses count
                    query = "SELECT COUNT(*) FROM DriverLicenses";
                    command = new SqlCommand(query, connection);
                    object driverLicensesCount = command.ExecuteScalar();
                    DriverLicensesCount.InnerText = driverLicensesCount != null ? driverLicensesCount.ToString() : "0";

                    // Get bank details count
                    query = "SELECT COUNT(*) FROM UserBankDetails";
                    command = new SqlCommand(query, connection);
                    object bankDetailsCount = command.ExecuteScalar();
                    BankDetailsCount.InnerText = bankDetailsCount != null ? bankDetailsCount.ToString() : "0";

                    // Get company ratings count
                    query = "SELECT AVG(Rating) FROM CompanyRatings";
                    command = new SqlCommand(query, connection);
                    object ratingsAverage = command.ExecuteScalar();
                    if (ratingsAverage != DBNull.Value && ratingsAverage != null)
                    {
                        CompanyRatingsCount.InnerText = ratingsAverage.ToString();
                    }
                    else
                    {
                        CompanyRatingsCount.InnerText = "0";
                    }
                }
            }
            catch (SqlException ex)
            {
                // Handle SQL exception
                Response.Write("An error occurred: " + ex.Message);
            }
            catch (Exception ex)
            {
                // Handle other exceptions
                Response.Write("An error occurred: " + ex.Message);
            }
        }


    }
}
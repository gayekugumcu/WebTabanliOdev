using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace todo
{
    public partial class Gorevler : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                GorevleriGetir();
            }
        }
        private void GorevleriGetir()
        {
            string baglanti = ConfigurationManager.ConnectionStrings["todoDBConnection"].ConnectionString;

            using (SqlConnection con = new SqlConnection(baglanti))
            {
                string sorgu = "SELECT * FROM Gorevler";

                SqlDataAdapter da = new SqlDataAdapter(sorgu, con);

                DataTable dt = new DataTable();

                da.Fill(dt);

                gvGorevler.DataSource = dt;
                gvGorevler.DataBind();
            }
        }

        protected void chkDurum_CheckedChanged(object sender, EventArgs e)
        {
            CheckBox chk = (CheckBox)sender;

            GridViewRow satir = (GridViewRow)chk.NamingContainer;

            int gorevID = Convert.ToInt32(gvGorevler.DataKeys[satir.RowIndex].Value);

            string baglanti = ConfigurationManager.ConnectionStrings["todoDBConnection"].ConnectionString;

            using (SqlConnection con = new SqlConnection(baglanti))
            {
                string sorgu = "UPDATE Gorevler SET Durum = @Durum WHERE GorevID = @GorevID";

                SqlCommand cmd = new SqlCommand(sorgu, con);

                cmd.Parameters.AddWithValue("@Durum", chk.Checked);
                cmd.Parameters.AddWithValue("@GorevID", gorevID);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }
            lblMesaj.Text = "";
        }

        protected void gvGorevler_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "GorevDuzenle")
            {
                int satirIndex = Convert.ToInt32(e.CommandArgument);

                int gorevID = Convert.ToInt32(gvGorevler.DataKeys[satirIndex].Value);

                Response.Redirect("GorevDuzenle.aspx?id=" + gorevID);
            }
            else if (e.CommandName == "GorevSil")
            {
                int satirIndex = Convert.ToInt32(e.CommandArgument);

                int gorevID = Convert.ToInt32(gvGorevler.DataKeys[satirIndex].Value);

                string baglanti = ConfigurationManager.ConnectionStrings["todoDBConnection"].ConnectionString;

                using (SqlConnection con = new SqlConnection(baglanti))
                {
                    string sorgu = "DELETE FROM Gorevler WHERE GorevID = @GorevID";

                    SqlCommand cmd = new SqlCommand(sorgu, con);

                    cmd.Parameters.AddWithValue("@GorevID", gorevID);

                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

                GorevleriGetir();

                lblMesaj.Text = "Görev başarıyla silindi!";
            }
        }
    }
}
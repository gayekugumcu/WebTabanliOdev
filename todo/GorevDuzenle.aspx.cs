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
    public partial class GorevDuzenle : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                GoreviGetir();
            }
        }

        private void GoreviGetir()
        {
            int gorevID;

            if (!int.TryParse(Request.QueryString["id"], out gorevID))
            {
                Response.Redirect("Gorevler.aspx");
                return;
            }

            string baglanti = ConfigurationManager.ConnectionStrings["todoDBConnection"].ConnectionString;

            using (SqlConnection con = new SqlConnection(baglanti))
            {
                string sorgu = "SELECT * FROM Gorevler WHERE GorevID = @GorevID";

                SqlCommand cmd = new SqlCommand(sorgu, con);

                cmd.Parameters.AddWithValue("@GorevID", gorevID);

                con.Open();

                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    txtGorevAdi.Text = dr["GorevAdi"].ToString();
                    txtAciklama.Value = dr["Aciklama"].ToString();
                }
                else
                {
                    Response.Redirect("Gorevler.aspx");
                }

                dr.Close();
                con.Close();
            }
        }

        protected void btnGuncelle_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }
            int gorevID;

            if (!int.TryParse(Request.QueryString["id"], out gorevID))
            {
                Response.Redirect("Gorevler.aspx");
                return;
            }

            string baglanti = ConfigurationManager.ConnectionStrings["todoDBConnection"].ConnectionString;

            using (SqlConnection con = new SqlConnection(baglanti))
            {
                string sorgu = "UPDATE Gorevler SET GorevAdi = @GorevAdi, Aciklama = @Aciklama WHERE GorevID = @GorevID";

                SqlCommand cmd = new SqlCommand(sorgu, con);

                cmd.Parameters.AddWithValue("@GorevAdi", txtGorevAdi.Text);
                cmd.Parameters.AddWithValue("@Aciklama", txtAciklama.Value);
                cmd.Parameters.AddWithValue("@GorevID", gorevID);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            Response.Redirect("Gorevler.aspx");
        }

        protected void btnIptal_Click(object sender, EventArgs e)
        {
            Response.Redirect("Gorevler.aspx");
        }
    }
}
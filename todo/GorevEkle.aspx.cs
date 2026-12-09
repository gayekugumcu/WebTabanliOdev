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
    public partial class GorevEkle : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnKaydet_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }
            string baglanti = ConfigurationManager.ConnectionStrings["todoDBConnection"].ConnectionString;

            using (SqlConnection con = new SqlConnection(baglanti))
            {
                string sorgu = "INSERT INTO Gorevler (GorevAdi, Aciklama) VALUES (@GorevAdi, @Aciklama)";

                SqlCommand cmd = new SqlCommand(sorgu, con);

                cmd.Parameters.AddWithValue("@GorevAdi", txtGorevAdi.Text);
                cmd.Parameters.AddWithValue("@Aciklama", txtAciklama.Value);

                con.Open();
                cmd.ExecuteNonQuery();

                con.Close();
            }

            txtGorevAdi.Text = "";
            txtAciklama.Value = "";
            lblMesaj.Text = "Görev başarıyla eklendi!";
        }

        protected void btnTemizle_Click(object sender, EventArgs e)
        {
            txtGorevAdi.Text = "";
            txtAciklama.Value = "";
            lblMesaj.Text = "";
        }
    }
}
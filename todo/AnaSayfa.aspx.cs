using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;

namespace todo
{
    public partial class AnaSayfa : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        protected void btnGorevEkle_Click(object sender, EventArgs e)
        {
            Response.Redirect("GorevEkle.aspx");
        }

        protected void btnGorevlerim_Click(object sender, EventArgs e)
        {
            Response.Redirect("Gorevler.aspx");
        }
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using Microsoft.Reporting.WebForms;

namespace todo
{
    public partial class Raporlar : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string baglanti = ConfigurationManager.ConnectionStrings["todoDBConnection"].ConnectionString;

                using (SqlConnection con = new SqlConnection(baglanti))
                {
                    string sorgu = "SELECT * FROM Gorevler";

                    SqlDataAdapter da = new SqlDataAdapter(sorgu, con);

                    DataSet ds = new DataSet();

                    da.Fill(ds, "Gorevler");

                    ReportViewer1.Reset();

                    ReportViewer1.ProcessingMode = ProcessingMode.Local;

                    ReportViewer1.LocalReport.ReportPath = Server.MapPath("~/Raporlar.rdlc");

                    ReportViewer1.LocalReport.DataSources.Clear();

                    ReportDataSource rds = new ReportDataSource("GorevRaporDataSet", ds.Tables["Gorevler"]);

                    ReportViewer1.LocalReport.DataSources.Add(rds);

                    ReportViewer1.LocalReport.Refresh();
                }
            }
        }
    }
}
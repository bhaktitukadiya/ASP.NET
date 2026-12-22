using Disconnected.DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Disconnected
{
    public partial class DisplayStudent : System.Web.UI.Page
    {
        private StudentDAL dal = new StudentDAL();
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                DataTable dt=dal.getStudent();
                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }
    }
}
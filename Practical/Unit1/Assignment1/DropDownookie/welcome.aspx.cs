using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DropDownookie
{
    public partial class welcome : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["name"]!=null)
            {
                lblWelcome.Text = "Welcome " + Session["name"].ToString();
            }
            else
            {
                lblWelcome.Text = "Session Expired";
            }
        }
    }
}
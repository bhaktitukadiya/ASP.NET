using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DropDownookie
{
    public partial class User : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["name"]!=null)
            {
                Label1.Text = "Welcome " + Session["name"];
            }
            else
            {
                Label1.Text = "Not Any User";
            }
        }
    }
}
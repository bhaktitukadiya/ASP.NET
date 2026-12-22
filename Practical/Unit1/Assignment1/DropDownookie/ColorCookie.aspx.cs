using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DropDownookie
{
    public partial class ColorCookie : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                HttpCookie cookie = Request.Cookies["BGColor"];

                if (cookie != null)
                {
                    string color = cookie.Value;

                    body1.Style["background-color"] = color;
                    DropDownList1.SelectedValue = color;
                }
            }
        }

        protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        {
            string color = DropDownList1.SelectedValue;

            if (color != "Select Color")
            {
                body1.Style["background-color"] = color;

                HttpCookie cookie = new HttpCookie("BGColor");
                cookie.Value = color;
                cookie.Expires = DateTime.Now.AddDays(30);

                Response.Cookies.Add(cookie);
            } 
        }
    }
}
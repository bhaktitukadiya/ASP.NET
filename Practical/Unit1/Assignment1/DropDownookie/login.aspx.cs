using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DropDownookie
{
    public partial class login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if(Page.IsValid)
            {
                string username=txtUsername.Text;
                string password= txtPassword.Text;

                if(username=="Admin" && password == "Admin")
                {
                    Session["name"]= username;
                    Response.Redirect("Admin.aspx");
                }
                else if(username=="User"&&password=="User")
                {
                    Session["name"] = username;
                    Response.Redirect("User.aspx");
                }
                else
                {
                    lblMessage.Text = "Invalid Username or Password";
                }
                
            }
        }
    }
}
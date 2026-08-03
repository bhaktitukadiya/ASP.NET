using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CheckBoxDemo
{
    public partial class CheckUncheck : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btn_signup_Click(object sender, EventArgs e)
        {
            if(cb_tc.Checked)
            {
                lbl_result.Text = "Terms And Condition Accepted";
            }
            else
            {
                lbl_result.Text = "Terms and Condition Denied";
            }
        }
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace RadioButtonDemo
{
    public partial class RaadioSingle : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btn_result_Click(object sender, EventArgs e)
        {
            if(rb_male.Checked)
            {
                lbl_result.Text = "Male";
            }
            else if(rb_female.Checked)
            {
                lbl_result.Text = "Female";
            }
            else if(rb_other.Checked)
            {
                lbl_result.Text="Other";
            }
            else
            {
                lbl_result.Text = "No Gender Select";
            }
        }
    }
}
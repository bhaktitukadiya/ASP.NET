using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CheckBoxDemo
{
    public partial class CheckBox2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void cb_tc_CheckedChanged(object sender, EventArgs e)
        {
            if(cb_tc.Checked== true)
            {
                btn_signup.Enabled = true;
            }
            else
            {
                btn_signup.Enabled = false;
            }
        }
    }
}
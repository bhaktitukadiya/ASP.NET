using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CheckBoxDemo
{
    public partial class CheckBoxClassTask : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btn_order_Click(object sender, EventArgs e)
        {
            int Total = 0;

            if(cb_pizza.Checked)
            {
                Total = Total + 800;
            }
            if(cb_burger.Checked)
            {
                Total =Total+ 300;
            }
            if(cb_drink.Checked)
            {
                Total =Total+ 100;
            }

            if(Total == 0)
            {
                ord_disp.Text = "Please Select Any Iteam";
            }
            ord_disp.Text = "Total Amount Is : "+Total.ToString();
        }
    }
}
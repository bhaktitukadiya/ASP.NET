using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Assignment1
{
    public partial class DropDownListAndListBox : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btn_submit1_Click(object sender, EventArgs e)
        {
            lbl_lst_result.Text=DropDownList1.SelectedItem.ToString();
        }

        protected void btn_submit2_Click(object sender, EventArgs e)
        {
            String Dist = "";

            foreach(ListItem i in ListBox1.Items)
            {
                if (i.Selected)
                    Dist += i.Text +" ";
            }
            lbl_rsl_result.Text= Dist;
        }
    }
}
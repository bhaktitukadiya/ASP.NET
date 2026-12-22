using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Assignment1
{
    public partial class CheckBoxAndCheckBoxList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {

        }

        protected void btn_cb1_Click(object sender, EventArgs e)
        {
            String Sub = "";
            if (cb_coa.Checked)

                Sub += "COA ";

            if (cb_dbms.Checked)
                Sub += "DBMS ";

            if (cb_eng.Checked)
                Sub += "ENGLISH ";

            if (cb_python.Checked)
                Sub += "Python ";

            lbl_cb1.Text = Sub;
        }

        protected void btn_cb2_Click(object sender, EventArgs e)
        {
            String Sub2 = "";

            foreach(ListItem iteame in CheckBoxList1.Items)
            {
                if(iteame.Selected)
                    Sub2+= iteame.Text+" ";
            }
            lbl_cb2.Text = Sub2;
        }
    }
}
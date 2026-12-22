using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Assignment1
{
    public partial class RadioButton : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btn_sub1_Click(object sender, EventArgs e)
        {
            String gender = "";

            if (rb_male.Checked)

                gender = "Male";

            else if (rb_female.Checked)

                gender = "Female";

            else
                gender = "Other";

            lbl_gen1.Text=gender;
        }

        protected void btn_sub2_Click(object sender, EventArgs e)
        {
            lbl_gen2.Text=RadioButtonList1.SelectedItem.ToString();
        }
    }
}
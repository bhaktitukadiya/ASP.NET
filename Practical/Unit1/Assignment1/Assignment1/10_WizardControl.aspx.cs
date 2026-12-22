using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Assignment1
{
    public partial class WizardControl : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Wizard1_FinishButtonClick(object sender, WizardNavigationEventArgs e)
        {

            if(!Page.IsValid)
            {
                return;
            }
            Label1.Text = "Registration Complete Successfully <br/><br/>";

            Label1.Text += "Name: " + txtName.Text + "<br/>";
            Label1.Text += "Age: " + txtAge.Text + "<br/>";
            Label1.Text += "Email: " + txtEmail.Text + "<br/>";
            Label1.Text += "Mobile: " + txtMobile.Text;


        }

        protected void Wizard1_CancelButtonClick(object sender, EventArgs e)
        {
            txtName.Text = "";
            txtAge.Text = "";
            txtEmail.Text = "";
            txtMobile.Text = "";

            Label1.Text = "";

            Wizard1.ActiveStepIndex = 0;
        }
    }
}
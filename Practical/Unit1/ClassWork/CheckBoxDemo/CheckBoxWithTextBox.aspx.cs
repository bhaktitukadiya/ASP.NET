using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CheckBoxDemo
{
    public partial class CheckBoxWithTextBox : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void TextBox1_TextChanged(object sender, EventArgs e)
        {

        }

        protected void cb_pizza_CheckedChanged(object sender, EventArgs e)
        {
            tb_pizza.Enabled=cb_pizza.Checked;

            if (cb_pizza.Checked)
            {
                tb_pizza.Text = "1";
            }
            else
            {
                tb_pizza.Text = "";
            }
        }

        protected void cb_burger_CheckedChanged(object sender, EventArgs e)
        {
            tb_burger.Enabled = cb_burger.Checked;

            if (cb_burger.Checked)
            {
                tb_burger.Text = "1";
            }
            else
            {
                tb_burger.Text = "";
            }
        }

        protected void TextBox2_TextChanged(object sender, EventArgs e)
        {

        }

        protected void cb_drink_CheckedChanged(object sender, EventArgs e)
        {
            tb_drink.Enabled = cb_drink.Checked;

            if (cb_drink.Checked)
            {
                tb_drink.Text = "1";
            }
            else
            {
                tb_drink.Text = "";
            }
        }

        protected void btn_ord_Click(object sender, EventArgs e)
        {
            int Total = 0;

            if(cb_pizza.Checked)
            {
                Total += int.Parse(tb_pizza.Text) * 800;    
            }
            if(cb_burger.Checked)
            {
                Total += int.Parse(tb_burger.Text) * 300;
            }
            if(cb_drink.Checked)
            {
                Total += int.Parse(tb_drink.Text) * 100;
            }
            lbl_amount.Text ="Total Amount Is :" +Total.ToString();
        }
    }
}
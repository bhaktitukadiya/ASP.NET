using Disconnected.DAL;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Disconnected
{
    public partial class InserStudent : System.Web.UI.Page
    {
        StudentDAL dal = new StudentDAL();
        DataTable dt;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {

                dt = dal.getStudent();
                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            StudentDAL dal = new StudentDAL();

            dt = dal.AddStudent(TextBox1.Text,DropDownList1.SelectedItem.ToString(), TextBox2.Text);
            GridView1.DataSource=dt;
            GridView1.DataBind();


        }
    }
}
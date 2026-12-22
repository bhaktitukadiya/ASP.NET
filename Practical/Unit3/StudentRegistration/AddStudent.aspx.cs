using StudentRegistration.DAL;
using StudentRegistration.Module;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace StudentRegistration
{
    public partial class AddStudent : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Student student = new Student();

            student.name = txt_name.Text;
            student.course = dd_course.SelectedItem.Text;
            student.mobile = txt_mobile.Text;
            //student.email = txt_email.Text;
            //student.address = txt_address.Text;

            StudentDAL std=new StudentDAL();

            int result = std.InsertStudent(student);

            if(result > 0)
            {
                Label1.Text = "Student added successfully!";
                Label1.ForeColor = System.Drawing.Color.Green;
            }
            else
            {
                Label1.Text = "Error adding student.";
                Label1.ForeColor = System.Drawing.Color.Red;

            }
        }
    }
}
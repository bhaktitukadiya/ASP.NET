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
    public partial class UpdateStudent : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                DropDownList1.Items.Clear();
                StudentDAL studentDAL=new StudentDAL();
                var rollNos=studentDAL.getAllRollNumber();
                foreach(var roll in rollNos)
                {
                    DropDownList1.Items.Add(roll.ToString());
                }
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Student student=new Student();

            student.roll = Convert.ToInt32(txt_id.Text);
            student.name = txt_name.Text;
            student.course = dd_course.SelectedItem.ToString();
            student.mobile = txt_mobile.Text;

            StudentDAL std=new StudentDAL();
            int result = std.UpdateStudent(student);

            if(result > 0)
            {
                Label1.Text = "Student updated successfully!";
            }
            else
            {
                Label1.Text = "Error updating student.";
            }
        }

        protected void txt_id_TextChanged(object sender, EventArgs e)
        {

        }
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Assignment1
{
    public partial class Student_Information : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btn_submit_Click(object sender, EventArgs e)
        {
            String name=txt_nm.Text;
            String enroll_no=txt_er.Text;
            String city=txt_ct.Text;

            lbl_result.Text= "Name : "+name +"</br>"+
                "Enrollment Number : "+ enroll_no+"</br>"+
                "City : " +city;


        }
    }
}
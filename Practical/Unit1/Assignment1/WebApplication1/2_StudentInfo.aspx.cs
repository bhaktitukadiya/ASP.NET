using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class _2_StudentInfo : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btn_rslt_Click(object sender, EventArgs e)
        {
            lbl_rslt.Text = "Name   :  "+txt_nm.Text +" EnrollMent Number   :   "+txt_en.Text+"\n  City    :   "+txt_ct.Text;
        }
    }
}
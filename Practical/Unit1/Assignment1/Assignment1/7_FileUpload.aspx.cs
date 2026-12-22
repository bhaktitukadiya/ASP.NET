using System;
using System.Collections.Generic;
using System.Linq;
using System.Reflection.Emit;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Assignment1
{
    public partial class FileUpload : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (FileUpload1.HasFile)
            {
                //Store The Extension Of File In extension Variable

                string extension = System.IO.Path.GetExtension(FileUpload1.FileName);

                //Checkin Whether File Is extension is .jpg,.png or .jpeg 

                if (extension == ".jpg" || extension == ".png" || extension == ".jpeg")
                {
                    //if condition is true then store the file location on path Variable

                    string path = Server.MapPath("~/upload/") + FileUpload1.FileName;

                    //then Store file on upload Folder

                    FileUpload1.SaveAs(path);

                    Label1.Text = "Image Uploaded Successfully!";
                }
                else
                {
                    Label1.Text = "Only JPG, JPEG and PNG files are allowed.";
                }
            }
            else
            {
                Label1.Text = "Please select a file.";
            }
        }
    }
}
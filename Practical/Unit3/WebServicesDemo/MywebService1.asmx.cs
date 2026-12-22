using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;

namespace WebServicesDemo
{
    /// <summary>
    /// Summary description for MywebService1
    /// </summary>
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    // To allow this Web Service to be called from script, using ASP.NET AJAX, uncomment the following line. 
    // [System.Web.Script.Services.ScriptService]
    public class MywebService1 : System.Web.Services.WebService
    {

        [WebMethod]
        public string HelloWorld()
        {
            return "Hello World";
        }
        [WebMethod]
        public int Mysum(int no1, int no2)
        {
            int ans = no1 + no2;
            return ans;
        }
        [WebMethod]
        public string Oddeven(int no)
        {
            int ans = no % 2;

            if(no==0)
            {
                return "Even Number ";
            }
            else
            {
                return "Odd Number ";
            }
        }
    }
}

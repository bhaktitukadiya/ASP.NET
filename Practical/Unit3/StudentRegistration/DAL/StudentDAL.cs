using StudentRegistration.Module;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace StudentRegistration.DAL
{
    public class StudentDAL
    {
        string connstring = ConfigurationManager.ConnectionStrings["CollegeDBConnection"].ConnectionString;
        
        public int InsertStudent(Student s)
        {
            SqlConnection con= new SqlConnection(connstring);

            string query = "INSERT INTO Student (name,course,mobile)" +
                "VALUES(@name,@course,@mobile)";

            SqlCommand cmd = new SqlCommand(query, con);

            cmd.Parameters.AddWithValue("@name",s.name);
            cmd.Parameters.AddWithValue("@course",s.course);
            cmd.Parameters.AddWithValue("@mobile",s.mobile);

            con.Open();

            int result=cmd.ExecuteNonQuery();

            con.Close();
            return result;
        }
        public List<int> getAllRollNumber()
        {
            List<int> rollNumbers = new List<int>();

            SqlConnection con = new SqlConnection(connstring);

            string query = "SELECT ROLL FROM STUDENT ORDER BY ROLL";
            SqlCommand cmd = new SqlCommand(query, con);
            con.Open() ;    
            SqlDataReader dr=cmd.ExecuteReader();
            while(dr.Read())
            {
                rollNumbers.Add(Int32.Parse(dr["ROLL"].ToString()));
            }
            con.Close();
            return rollNumbers;
        }
        public int UpdateStudent(Student s)
        {

            SqlConnection con = new SqlConnection(connstring);

            string query = "UPDATE Student SET name=@name, course=@course, mobile=@mobile WHERE roll=@roll";
            SqlCommand cmd = new SqlCommand(query, con);

            cmd.Parameters.AddWithValue("@name", s.name);
            cmd.Parameters.AddWithValue("@course", s.course);
            cmd.Parameters.AddWithValue("@mobile", s.mobile);
            cmd.Parameters.AddWithValue("@roll", s.roll);

            con.Open();
            int result = cmd.ExecuteNonQuery();
            con.Close();

            return result;
        }
    }
}
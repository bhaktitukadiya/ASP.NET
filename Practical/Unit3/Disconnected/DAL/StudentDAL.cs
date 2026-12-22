using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace Disconnected.DAL
{
    public class StudentDAL
    {
        private readonly string connectionString;
        private SqlDataAdapter adapter;
        private DataTable StudentTable;

        public StudentDAL()
        {
            connectionString = ConfigurationManager.ConnectionStrings["CollegeDBConnection"].ConnectionString;
            SqlConnection con = new SqlConnection(connectionString);
            string query = "SELECT * FROM Student";
            adapter = new SqlDataAdapter(query, con);
            SqlCommandBuilder builder = new SqlCommandBuilder(adapter);
            StudentTable = new DataTable();
            adapter.Fill(StudentTable);

        }
        public DataTable getStudent()
        {

            return StudentTable;
        }
        public DataTable AddStudent(string name, string course, string phone)
        {
            DataRow dr = StudentTable.NewRow();
            dr["Name"] = name;
            dr["Course"] = course;
            dr["Mobile"] = phone;
            StudentTable.Rows.Add(dr);
            adapter.Update(StudentTable);
            return StudentTable;
        }
        public DataTable UpdateStudent(int roll, string name, string course, string mobile)
        {
            DataRow[] rows = StudentTable.Select("roll = " + roll);

            if (rows.Length > 0)
            {
                rows[0]["Name"] = name;
                rows[0]["Course"] = course;
                rows[0]["Mobile"] = mobile;

                adapter.Update(StudentTable);
            }
            return StudentTable;
        }
    }
}
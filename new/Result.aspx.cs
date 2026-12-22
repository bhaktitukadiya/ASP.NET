using System;

namespace CMCQQuiz
{
    public partial class Result : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int score = Session["Score"] == null ? 0 : (int)Session["Score"];
                int total = Session["Questions"] == null ? 100 :
                    ((System.Collections.Generic.List<Quiz.Question>)Session["Questions"]).Count;

                int wrong = total - score;
                double percentage = score * 100.0 / total;

                lblScore.Text = score + "/" + total;
                lblCorrect.Text = score.ToString();
                lblWrong.Text = wrong.ToString();
                lblPercentage.Text = percentage.ToString("0.00");

                if (percentage >= 90) lblGrade.Text = "Excellent - A+";
                else if (percentage >= 80) lblGrade.Text = "Very Good - A";
                else if (percentage >= 70) lblGrade.Text = "Good - B";
                else if (percentage >= 60) lblGrade.Text = "Average - C";
                else if (percentage >= 50) lblGrade.Text = "Pass - D";
                else lblGrade.Text = "Needs Improvement - F";
            }
        }
    }
}

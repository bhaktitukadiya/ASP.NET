using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CMCQQuiz
{
    public partial class Result : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ShowResult();
            }
        }

        void ShowResult()
        {
            int score = (int)Session["Score"];

            int total =
                (int)Session["TotalQuestions"];

            double percentage =
                ((double)score / total) * 100;

            lblScore.Text =
                score + " / " + total;

            lblPercentage.Text =
                "Percentage: " +
                percentage.ToString("0.00") +
                "%";

            if (percentage >= 80)
            {
                lblMessage.Text =
                    "Excellent! 🎯";
            }
            else if (percentage >= 60)
            {
                lblMessage.Text =
                    "Very Good! 👍";
            }
            else if (percentage >= 40)
            {
                lblMessage.Text =
                    "Good! Keep Practicing. 📚";
            }
            else
            {
                lblMessage.Text =
                    "Keep Learning and Try Again! 💪";
            }
        }

        protected void btnTryAgain_Click(
            object sender,
            EventArgs e)
        {
            Response.Redirect("Quiz.aspx");
        }

        protected void btnReview_Click(
            object sender,
            EventArgs e)
        {
            Response.Redirect("Review.aspx");
        }

        protected void btnHome_Click(
            object sender,
            EventArgs e)
        {
            Response.Redirect("Default.aspx");
        }
    }
}

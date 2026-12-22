using System;
using System.Collections.Generic;

namespace CMCQQuiz
{
    public partial class Review : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadReview();
            }
        }

        void LoadReview()
        {
            List<Quiz.Question> questions =
                (List<Quiz.Question>)Session["QuizQuestions"];

            Dictionary<int, int> answers =
                (Dictionary<int, int>)Session["Answers"];

            List<ReviewItem> reviewList =
                new List<ReviewItem>();

            for (int i = 0; i < questions.Count; i++)
            {
                Quiz.Question question = questions[i];

                string yourAnswer = "Not Answered";

                bool isCorrect = false;

                if (answers.ContainsKey(i))
                {
                    int selectedAnswer =
                        answers[i];

                    yourAnswer =
                        question.Options[selectedAnswer];

                    isCorrect =
                        selectedAnswer ==
                        question.CorrectAnswer;
                }

                reviewList.Add(
                    new ReviewItem
                    {
                        QuestionText =
                            question.QuestionText,

                        YourAnswer =
                            yourAnswer,

                        CorrectAnswer =
                            question.Options[
                                question.CorrectAnswer
                            ],

                        IsCorrect =
                            isCorrect
                    }
                );
            }

            rptReview.DataSource = reviewList;

            rptReview.DataBind();
        }

        protected void btnHome_Click(
            object sender,
            EventArgs e)
        {
            Response.Redirect("Default.aspx");
        }


        public class ReviewItem
        {
            public string QuestionText { get; set; }

            public string YourAnswer { get; set; }

            public string CorrectAnswer { get; set; }

            public bool IsCorrect { get; set; }
        }
    }
}
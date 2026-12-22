<%@ Page Title="Quiz Instructions" Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Instructions.aspx.cs"
    Inherits="CMCQQuiz.Instructions" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <div class="container mt-5">

        <div class="card shadow">

            <!-- Header -->
            <div class="card-header bg-primary text-white text-center">
                <h2 class="mb-0">
                    C Programming Quiz Instructions
                </h2>
            </div>

            <!-- Body -->
            <div class="card-body p-4">

                <div class="alert alert-info">
                    <strong>Read the instructions carefully before starting the quiz.</strong>
                </div>

                <h4 class="mt-4">
                    📋 Quiz Details
                </h4>

                <ul class="list-group mb-4">

                    <li class="list-group-item">
                        <strong>Total Questions:</strong>
                        100 questions in the question bank
                    </li>

                    <li class="list-group-item">
                        <strong>Questions per Quiz:</strong>
                        10 random questions
                    </li>

                    <li class="list-group-item">
                        <strong>Time Limit:</strong>
                        10 minutes
                    </li>

                    <li class="list-group-item">
                        <strong>Question Type:</strong>
                        Multiple Choice Questions (MCQ)
                    </li>

                    <li class="list-group-item">
                        <strong>Options:</strong>
                        4 options for each question
                    </li>

                    <li class="list-group-item">
                        <strong>Correct Answer:</strong>
                        1 mark
                    </li>

                </ul>


                <h4 class="mt-4">
                    📝 Instructions
                </h4>

                <ol class="list-group list-group-numbered mb-4">

                    <li class="list-group-item">
                        The quiz contains 10 randomly selected questions.
                    </li>

                    <li class="list-group-item">
                        You have 10 minutes to complete the quiz.
                    </li>

                    <li class="list-group-item">
                        Select one answer for each question.
                    </li>

                    <li class="list-group-item">
                        Use the <strong>Next</strong> button to move to the next question.
                    </li>

                    <li class="list-group-item">
                        Use the <strong>Previous</strong> button to return to a previous question.
                    </li>

                    <li class="list-group-item">
                        Your selected answers are saved while moving between questions.
                    </li>

                    <li class="list-group-item">
                        When you reach the final question, click
                        <strong>Finish Quiz</strong>.
                    </li>

                    <li class="list-group-item">
                        Your score and percentage will be displayed on the result page.
                    </li>

                </ol>


                <!-- Warning -->
                <div class="alert alert-warning">

                    <strong>⚠ Important:</strong>

                    Once the timer reaches zero, the quiz will be submitted.

                </div>


                <!-- Start Button -->
                <div class="text-center mt-4">

                    <asp:Button
                        ID="btnStart"
                        runat="server"
                        Text="Start Quiz →"
                        CssClass="btn btn-primary btn-lg px-5"
                        OnClick="btnStart_Click" />

                </div>

            </div>

        </div>

    </div>

</asp:Content>
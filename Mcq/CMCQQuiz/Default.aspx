<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="CMCQQuiz._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

   <div class="container mt-5">

    <!-- Hero Section -->
    <div class="p-5 text-center text-white rounded shadow"
         style="background: linear-gradient(135deg, #593196, #8b5cf6);">

        <h1 class="display-4 fw-bold">
            C Programming MCQ Quiz
        </h1>

        <p class="lead mt-3">
            Test your knowledge of C Programming with our
            online multiple-choice quiz.
        </p>

        <asp:Button
            ID="btnStartQuiz"
            runat="server"
            Text="Start Quiz →"
            CssClass="btn btn-light btn-lg mt-3 px-5"
            OnClick="btnStartQuiz_Click" />

    </div>


    <!-- Quiz Information -->
    <div class="row mt-5 g-4">

        <div class="col-md-4">
            <div class="card h-100 shadow-sm text-center p-4">

                <div class="fs-1">📚</div>

                <h4 class="mt-3">
                    100 Questions
                </h4>

                <p class="text-muted">
                    A question bank containing
                    100 C Programming MCQs.
                </p>

            </div>
        </div>


        <div class="col-md-4">
            <div class="card h-100 shadow-sm text-center p-4">

                <div class="fs-1">🎯</div>

                <h4 class="mt-3">
                    10 Random Questions
                </h4>

                <p class="text-muted">
                    Every quiz selects 10 random
                    questions from the question bank.
                </p>

            </div>
        </div>


        <div class="col-md-4">
            <div class="card h-100 shadow-sm text-center p-4">

                <div class="fs-1">⏱️</div>

                <h4 class="mt-3">
                    10 Minutes
                </h4>

                <p class="text-muted">
                    Complete all 10 questions
                    within the given time.
                </p>

            </div>
        </div>

    </div>


    <!-- Topics -->
    <div class="text-center mt-5">

        <h2>
            C Programming Topics
        </h2>

        <p class="text-muted">
            Questions cover important C programming concepts.
        </p>

    </div>


    <div class="row g-3 mt-3">

        <div class="col-md-3">
            <div class="card shadow-sm p-3 text-center">
                Variables & Data Types
            </div>
        </div>

        <div class="col-md-3">
            <div class="card shadow-sm p-3 text-center">
                Operators
            </div>
        </div>

        <div class="col-md-3">
            <div class="card shadow-sm p-3 text-center">
                Loops
            </div>
        </div>

        <div class="col-md-3">
            <div class="card shadow-sm p-3 text-center">
                Arrays
            </div>
        </div>

        <div class="col-md-3">
            <div class="card shadow-sm p-3 text-center">
                Strings
            </div>
        </div>

        <div class="col-md-3">
            <div class="card shadow-sm p-3 text-center">
                Functions
            </div>
        </div>

        <div class="col-md-3">
            <div class="card shadow-sm p-3 text-center">
                Pointers
            </div>
        </div>

        <div class="col-md-3">
            <div class="card shadow-sm p-3 text-center">
                Structures
            </div>
        </div>

    </div>

</div>

</asp:Content>

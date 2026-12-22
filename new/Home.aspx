<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="CMCQQuiz.Home" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<section class="hero rounded-4 p-5 text-white">
    <div class="row align-items-center">
        <div class="col-lg-8">
            <span class="badge bg-light text-dark mb-3">100 MCQ Questions</span>
            <h1 class="display-5 fw-bold">C Programming MCQ Quiz</h1>
            <p class="lead">Test your knowledge of C programming from basic syntax to pointers, structures and file handling.</p>
            <a href="Quiz.aspx" class="btn btn-light btn-lg fw-bold">Start Quiz</a>
            <a href="Concepts.aspx" class="btn btn-outline-light btn-lg ms-2">Learn C Concepts</a>
        </div>
        <div class="col-lg-4 text-center mt-4 mt-lg-0">
            <div class="quiz-icon">C</div>
        </div>
    </div>
</section>

<div class="row g-4 mt-4">
    <div class="col-md-4"><div class="feature-card"><h4>📚 12 Topics</h4><p>Practice important C programming concepts.</p></div></div>
    <div class="col-md-4"><div class="feature-card"><h4>📝 100 Questions</h4><p>Four options for every question.</p></div></div>
    <div class="col-md-4"><div class="feature-card"><h4>🏆 Instant Result</h4><p>Get score, percentage and performance immediately.</p></div></div>
</div>
</asp:Content>

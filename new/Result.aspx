<%@ Page Title="Result" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Result.aspx.cs" Inherits="CMCQQuiz.Result" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<div class="result-box text-center">
    <div class="result-circle"><asp:Label ID="lblScore" runat="server">0/100</asp:Label></div>
    <h1 class="fw-bold mt-4">Quiz Completed!</h1>
    <p class="lead">Your C Programming Quiz Result</p>
    <div class="row g-3 mt-3">
        <div class="col-md-4"><div class="result-card"><h6>Correct</h6><h3><asp:Label ID="lblCorrect" runat="server"></asp:Label></h3></div></div>
        <div class="col-md-4"><div class="result-card"><h6>Wrong</h6><h3><asp:Label ID="lblWrong" runat="server"></asp:Label></h3></div></div>
        <div class="col-md-4"><div class="result-card"><h6>Percentage</h6><h3><asp:Label ID="lblPercentage" runat="server"></asp:Label>%</h3></div></div>
    </div>
    <asp:Label ID="lblGrade" runat="server" CssClass="badge bg-primary fs-5 mt-4 d-inline-block"></asp:Label>
    <br />
    <a href="Quiz.aspx" class="btn btn-primary btn-lg mt-4">Restart Quiz</a>
    <a href="Home.aspx" class="btn btn-outline-secondary btn-lg mt-4 ms-2">Home</a>
</div>
</asp:Content>

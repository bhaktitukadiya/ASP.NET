<%@ Page Title="Quiz Result" Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Result.aspx.cs"
    Inherits="CMCQQuiz.Result" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <div class="container mt-5">

        <div class="card shadow text-center">

            <div class="card-header bg-primary text-white">
                <h2>🎉 Quiz Completed!</h2>
            </div>

            <div class="card-body">

                <h4 class="mb-4">
                    Your Quiz Result
                </h4>

                <div class="mb-3">
                    <asp:Label ID="lblScore"
                        runat="server"
                        CssClass="display-4 fw-bold text-primary">
                    </asp:Label>
                </div>

                <div class="mb-3">
                    <asp:Label ID="lblPercentage"
                        runat="server"
                        CssClass="fs-4">
                    </asp:Label>
                </div>

                <div class="mb-4">
                    <asp:Label ID="lblMessage"
                        runat="server"
                        CssClass="fs-5 fw-bold">
                    </asp:Label>
                </div>

                <asp:Button ID="btnTryAgain"
                    runat="server"
                    Text="Try Another Quiz"
                    CssClass="btn btn-primary me-2"
                    OnClick="btnTryAgain_Click" />

                <asp:Button
                    ID="btnReview"
                    runat="server"
                    Text="📊 Review Answers"
                    CssClass="btn btn-success me-2"
                    OnClick="btnReview_Click" />

                <asp:Button ID="btnHome"
                    runat="server"
                    Text="Go to Home"
                    CssClass="btn btn-secondary"
                    OnClick="btnHome_Click" />

            </div>

        </div>

    </div>

</asp:Content>
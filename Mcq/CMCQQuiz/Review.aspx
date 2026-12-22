<%@ Page Title="Answer Review" Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Review.aspx.cs"
    Inherits="CMCQQuiz.Review" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <div class="container mt-5">

        <div class="card shadow">

            <div class="card-header bg-primary text-white text-center">
                <h2>📊 Answer Review</h2>
            </div>

            <div class="card-body">

                <asp:Repeater ID="rptReview"
                    runat="server">

                    <ItemTemplate>

                        <div class="card mb-4 shadow-sm">

                            <div class="card-body">

                                <h5>
                                    Question <%# Container.ItemIndex + 1 %>
                                </h5>

                                <p class="fw-bold">
                                    <%# Eval("QuestionText") %>
                                </p>

                                <p>
                                    <strong>Your Answer:</strong>

                                    <span class='<%# 
                                        (bool)Eval("IsCorrect")
                                        ? "text-success"
                                        : "text-danger" %>'>

                                        <%# Eval("YourAnswer") %>

                                    </span>

                                </p>

                                <p>
                                    <strong>Correct Answer:</strong>

                                    <span class="text-success">
                                        <%# Eval("CorrectAnswer") %>
                                    </span>

                                </p>

                                <p class='<%# 
                                    (bool)Eval("IsCorrect")
                                    ? "text-success"
                                    : "text-danger" %>'>

                                    <%# (bool)Eval("IsCorrect")
                                        ? "✅ Correct"
                                        : "❌ Wrong" %>

                                </p>

                            </div>

                        </div>

                    </ItemTemplate>

                </asp:Repeater>

                <div class="text-center mt-4">

                    <asp:Button
                        ID="btnHome"
                        runat="server"
                        Text="🏠 Go to Home"
                        CssClass="btn btn-primary"
                        OnClick="btnHome_Click" />

                </div>

            </div>

        </div>

    </div>

</asp:Content>
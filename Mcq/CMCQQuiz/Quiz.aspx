<%@ Page Title="C Quiz" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeBehind="Quiz.aspx.cs"
    Inherits="CMCQQuiz.Quiz" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <div class="container mt-4">

        <div class="card shadow">

            <!-- Header -->
            <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">

                <h3 class="mb-0">
                    C Programming MCQ Quiz
                </h3>

                <span id="timer"
                    class="badge bg-danger fs-5">
                    10:00
                </span>

            </div>

            <!-- Body -->
            <div class="card-body">

                <!-- Question Number -->
                <asp:Label ID="lblQuestionNo"
                    runat="server"
                    CssClass="fw-bold text-primary">
                </asp:Label>

                <hr />

                <!-- Question -->
                <h4>
                    <asp:Label ID="lblQuestion"
                        runat="server">
                    </asp:Label>
                </h4>

                <!-- Options -->
                <div class="mt-4">

                    <asp:RadioButtonList
                        ID="rblOptions"
                        runat="server"
                        CssClass="form-check">

                    </asp:RadioButtonList>

                </div>

                <!-- Message -->
                <asp:Label ID="lblMessage"
                    runat="server"
                    CssClass="text-danger">
                </asp:Label>

                <!-- Buttons -->
                <div class="d-flex justify-content-between mt-4">

                    <asp:Button
                        ID="btnPrevious"
                        runat="server"
                        Text="← Previous"
                        CssClass="btn btn-secondary"
                        OnClick="btnPrevious_Click" />

                    <asp:Button
                        ID="btnNext"
                        runat="server"
                        Text="Next →"
                        CssClass="btn btn-primary"
                        OnClick="btnNext_Click" />

                </div>

            </div>

        </div>

    </div>


    <!-- TIMER SCRIPT -->

    <script type="text/javascript">

        var timer;

        function startTimer(timeLeft) {

            clearInterval(timer);

            timer = setInterval(function () {

                var minutes =
                    Math.floor(timeLeft / 60);

                var seconds =
                    timeLeft % 60;

                if (seconds < 10) {
                    seconds = "0" + seconds;
                }

                document.getElementById("timer").innerHTML =
                    minutes + ":" + seconds;

                timeLeft--;

                if (timeLeft < 0) {

                    clearInterval(timer);

                    alert("Time is over!");

                    document.getElementById(
                        "<%= btnNext.ClientID %>"
                    ).click();

                }

            }, 1000);
        }

    </script>

</asp:Content>
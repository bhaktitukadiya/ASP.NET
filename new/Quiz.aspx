<%@ Page Title="Quiz" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeBehind="Quiz.aspx.cs" Inherits="CMCQQuiz.Quiz" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<div class="quiz-box">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h2 class="fw-bold mb-0">C Programming Quiz</h2>
        <span class="badge bg-danger fs-6">Time: <asp:Label ID="lblTimer" runat="server">30:00</asp:Label></span>
    </div>
    <div class="progress mb-4" style="height:10px;">
        <asp:Panel ID="pnlProgress" runat="server" CssClass="progress-bar" Style="width:1%;"></asp:Panel>
    </div>
    <asp:Label ID="lblQuestionNo" runat="server" CssClass="text-primary fw-bold"></asp:Label>
    <h4 class="mt-2"><asp:Label ID="lblQuestion" runat="server"></asp:Label></h4>
    <asp:RadioButtonList ID="rblOptions" runat="server" CssClass="option-list mt-4"></asp:RadioButtonList>
    <asp:Label ID="lblMessage" runat="server" CssClass="text-danger d-block mt-3"></asp:Label>
    <div class="d-flex justify-content-between mt-4">
        <asp:Button ID="btnPrevious" runat="server" Text="← Previous" CssClass="btn btn-outline-secondary" OnClick="btnPrevious_Click" />
        <asp:Button ID="btnNext" runat="server" Text="Next →" CssClass="btn btn-primary" OnClick="btnNext_Click" />
    </div>
</div>

<script type="text/javascript">
(function () {
    var seconds = 30 * 60;
    var key = "cquiz_time_left";
    if (sessionStorage.getItem(key) !== null) seconds = parseInt(sessionStorage.getItem(key));

    function updateTimer() {
        var min = Math.floor(seconds / 60);
        var sec = seconds % 60;
        var text = (min < 10 ? "0" : "") + min + ":" + (sec < 10 ? "0" : "") + sec;
        var el = document.getElementById("MainContent_lblTimer");
        if (el) el.innerHTML = text;
        sessionStorage.setItem(key, seconds);

        if (seconds <= 0) {
            sessionStorage.removeItem(key);
            window.location.href = "Result.aspx";
            return;
        }
        seconds--;
    }
    updateTimer();
    setInterval(updateTimer, 1000);
})();
</script>
</asp:Content>

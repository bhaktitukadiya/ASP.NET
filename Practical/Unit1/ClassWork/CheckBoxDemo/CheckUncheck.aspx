<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CheckUncheck.aspx.cs" Inherits="CheckBoxDemo.CheckUncheck" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
        <asp:CheckBox ID="cb_tc" runat="server" Height="50px" Text="I Agree For The Terms And Condition" />
        <p>
            &nbsp;</p>
        <p>
            <asp:Button ID="btn_signup" runat="server" OnClick="btn_signup_Click" Text="Signup" />
        </p>
        <p>
            &nbsp;</p>
        <p>
            <asp:Label ID="lbl_result" runat="server"></asp:Label>
        </p>
    </form>
</body>
</html>

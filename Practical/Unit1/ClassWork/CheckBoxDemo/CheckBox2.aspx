<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CheckBox2.aspx.cs" Inherits="CheckBoxDemo.CheckBox2" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
        <asp:CheckBox ID="cb_tc" runat="server" AutoPostBack="True" Checked="True" OnCheckedChanged="cb_tc_CheckedChanged" Text="I Agree For Terms And Condition" />
        <p>
            &nbsp;</p>
        <p>
            <asp:Button ID="btn_signup" runat="server" Height="39px" Text="Signup" Width="127px" />
        </p>
    </form>
</body>
</html>

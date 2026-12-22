<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewState.aspx.cs" Inherits="Assignment2.ViewState" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:TextBox
    ID="txtName"
    runat="server">
</asp:TextBox>

            <br />
            <br />

<asp:Button
    ID="btnSave"
    runat="server"
    Text="Save"
    OnClick="btnSave_Click" />

            <br />
            <br />

<asp:Label
    ID="lblResult"
    runat="server">
</asp:Label>
        </div>
    </form>
</body>
</html>

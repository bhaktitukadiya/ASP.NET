<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CheckBoxList.aspx.cs" Inherits="CheckBoxDemo.CheckBoxList" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
        <asp:CheckBoxList ID="cb_slt" runat="server" AutoPostBack="True" Height="178px" OnSelectedIndexChanged="CheckBoxList1_SelectedIndexChanged" Width="344px">
            <asp:ListItem>PIZZA     800</asp:ListItem>
            <asp:ListItem>BURGER     300</asp:ListItem>
            <asp:ListItem>COLD DRINK     100</asp:ListItem>
        </asp:CheckBoxList>
        <p>
            &nbsp;</p>
        <p>
            <asp:Button ID="Button1" runat="server" Height="67px" Text="Button" Width="134px" OnClick="Button1_Click" />
        </p>
        <p>
            &nbsp;</p>
        <p>
            <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
        </p>
    </form>
</body>
</html>

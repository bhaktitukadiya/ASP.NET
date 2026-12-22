<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="4_CheckBoxAndCheckBoxList.aspx.cs" Inherits="Assignment1.CheckBoxAndCheckBoxList" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
        <asp:CheckBox ID="cb_python" runat="server" Text="Python" />
        <br />
        <asp:CheckBox ID="cb_eng" runat="server" Text="English" />
        <br />
        <asp:CheckBox ID="cb_coa" runat="server" Text="COA" />
        <br />
        <asp:CheckBox ID="cb_dbms" runat="server" Text="DBMS" />
        <br />
        <br />
        <asp:Button ID="btn_cb1" runat="server" OnClick="btn_cb1_Click" Text="Submit1" />
        <br />
        <asp:Label ID="lbl_cb1" runat="server" Text="Label"></asp:Label>
        <br />
        <asp:CheckBoxList ID="CheckBoxList1" runat="server" RepeatDirection="Horizontal">
            <asp:ListItem Value="C">Language C</asp:ListItem>
            <asp:ListItem Value="C#">CSharp</asp:ListItem>
            <asp:ListItem>ASP.NET</asp:ListItem>
            <asp:ListItem>JAVA</asp:ListItem>
        </asp:CheckBoxList>
        <br />
        <asp:Button ID="btn_cb2" runat="server" OnClick="btn_cb2_Click" Text="Submit2" />
        <br />
        <asp:Label ID="lbl_cb2" runat="server" Text="Label"></asp:Label>
    </form>
</body>
</html>

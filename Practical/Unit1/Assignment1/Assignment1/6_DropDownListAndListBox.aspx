<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="6_DropDownListAndListBox.aspx.cs" Inherits="Assignment1.DropDownListAndListBox" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Label ID="lbl_state" runat="server" Text="Select State"></asp:Label>
            <br />
            <br />
            <asp:DropDownList ID="DropDownList1" runat="server">
                <asp:ListItem Value="GJ">Gujrat</asp:ListItem>
                <asp:ListItem Value="MH">Maharashtr</asp:ListItem>
                <asp:ListItem Value="TN">Tamilnadu</asp:ListItem>
                <asp:ListItem Value="GA">Goa</asp:ListItem>
            </asp:DropDownList>
            <br />
            <br />
            <asp:Button ID="btn_submit1" runat="server" OnClick="btn_submit1_Click" Text="Submit" />
            <br />
            <asp:Label ID="lbl_lst_result" runat="server" Text="Label"></asp:Label>
            <br />
            <br />
            <asp:Label ID="lbl_district" runat="server" Text="Label"></asp:Label>
            <br />
            <br />
            <asp:ListBox ID="ListBox1" runat="server" SelectionMode="Multiple">
                <asp:ListItem>Porbandar</asp:ListItem>
                <asp:ListItem>Surat</asp:ListItem>
                <asp:ListItem>Rajkot</asp:ListItem>
                <asp:ListItem>Kutch</asp:ListItem>
                <asp:ListItem></asp:ListItem>
            </asp:ListBox>
            <br />
        </div>
        <asp:Button ID="btn_submit2" runat="server" OnClick="btn_submit2_Click" Text="Submit" />
        <br />
        <asp:Label ID="lbl_rsl_result" runat="server" Text="Label"></asp:Label>
    </form>
</body>
</html>

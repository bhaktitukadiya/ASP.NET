<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="LoginForm.aspx.cs" Inherits="Validationdemo.LoginForm" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Label ID="lbl_username" runat="server" Text="UserName"></asp:Label>
            <br />
            <asp:TextBox ID="txt_username" runat="server"></asp:TextBox>
            <br />
            <asp:Label ID="lbl_password" runat="server" Text="Password"></asp:Label>
            <br />
            <asp:TextBox ID="txt_password" runat="server"></asp:TextBox>
            <br />
            <asp:Button ID="btn_login" runat="server" Text="LOGIN" OnClick="btn_login_Click" />
            <br />
            <asp:Label ID="lbl_result" runat="server" Text="Label"></asp:Label>
            <br />

        </div>
        
    </form>
</body>
</html>

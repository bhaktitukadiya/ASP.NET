<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="DropDownookie.login" %>
<!DOCTYPE html>

<html>
<head runat="server">
    <title>Login</title>
</head>

<body>

<form id="form1" runat="server">

    <h2>Login Page</h2>

    Username:
    <asp:TextBox ID="txtUsername" runat="server"></asp:TextBox>

    <asp:RequiredFieldValidator
        ID="RequiredFieldValidator1"
        runat="server"
        ControlToValidate="txtUsername"
        ErrorMessage="Username is required"
        ForeColor="Red">
    </asp:RequiredFieldValidator>

    <br /><br />

    Password:
    <asp:TextBox ID="txtPassword" runat="server"
        TextMode="Password">
    </asp:TextBox>

    <asp:RequiredFieldValidator
        ID="RequiredFieldValidator2"
        runat="server"
        ControlToValidate="txtPassword"
        ErrorMessage="Password is required"
        ForeColor="Red">
    </asp:RequiredFieldValidator>

    <br /><br />

    <asp:Button ID="Button1" runat="server"
        Text="Login"
        OnClick="Button1_Click" />

    <br /><br />

    <asp:Label ID="lblMessage" runat="server"
        ForeColor="Red">
    </asp:Label>

</form>

</body>
</html>
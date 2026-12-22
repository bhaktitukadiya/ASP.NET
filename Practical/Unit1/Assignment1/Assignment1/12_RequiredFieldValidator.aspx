<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="12_RequiredFieldValidator.aspx.cs" Inherits="Assignment1.RequiredFieldValidator" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Label ID="Label1" runat="server" Text="Ennter First Name : " Font-Size="X-Large"></asp:Label>
            <asp:TextBox ID="txt_firstname" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv_name" runat="server" ErrorMessage="RequiredFieldValidator" ForeColor="Red" ControlToValidate="txt_firstname">First Name Required</asp:RequiredFieldValidator>
        </div>
        <asp:Label ID="Label2" runat="server" Text="Enter Last Name : " Font-Size="X-Large"></asp:Label>
        <asp:TextBox ID="txt_lastname" runat="server"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfv_ln" runat="server" ControlToValidate="txt_lastname" ErrorMessage="Last Name Required" ForeColor="Red"></asp:RequiredFieldValidator>
        <br />
        <br />
        <br />
        <asp:Button ID="Button1" runat="server" Text="Button" OnClick="Button1_Click" />
        <p>
            &nbsp;</p>
        <asp:Label ID="lbl_result" runat="server" Text="Label"></asp:Label>
    </form>
</body>
</html>

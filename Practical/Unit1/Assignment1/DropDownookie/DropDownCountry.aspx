<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DropDownCountry.aspx.cs" Inherits="DropDownookie.DropDownCountry" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
            <asp:DropDownList ID="DropDownList1" runat="server" OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged" style="height: 29px">
            </asp:DropDownList>
        </div>
    </form>
</body>
</html>

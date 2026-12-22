<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ColorCookie.aspx.cs" Inherits="DropDownookie.ColorCookie" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body id="body1" runat="server">
    <form id="form1" runat="server">
        <div>
            
            <asp:Label ID="lbl_bg"
                runat="server"
                Text="Select BG Color : "
                Font-Size="Large">
            </asp:Label>

            <asp:DropDownList
                ID="DropDownList1"
                runat="server"
                AutoPostBack="True"
                OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged">

                <asp:ListItem>Select Color</asp:ListItem>
                <asp:ListItem>Red</asp:ListItem>
                <asp:ListItem>Green</asp:ListItem>
                <asp:ListItem>Blue</asp:ListItem>
                <asp:ListItem>Yellow</asp:ListItem>
                <asp:ListItem>Pink</asp:ListItem>
                <asp:ListItem>Orange</asp:ListItem>

            </asp:DropDownList>
        </div>
    </form>
</body>
</html>

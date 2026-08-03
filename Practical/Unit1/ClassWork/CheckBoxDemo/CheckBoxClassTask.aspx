<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CheckBoxClassTask.aspx.cs" Inherits="CheckBoxDemo.CheckBoxClassTask" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
        <p>
            <asp:CheckBox ID="cb_pizza" runat="server" Text="Pizza" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 800</p>
        <p>
            &nbsp;</p>
        <p>
            <asp:CheckBox ID="cb_burger" runat="server" Text="Burger" />
&nbsp;&nbsp;&nbsp;&nbsp; 300</p>
        <p>
            &nbsp;</p>
        <p>
            <asp:CheckBox ID="cb_drink" runat="server" Text="Cold Drink       100" />
        </p>
        <p>
            &nbsp;</p>
        <p>
            <asp:Button ID="btn_order" runat="server" OnClick="btn_order_Click" Text="Order" />
        </p>
        <p>
            &nbsp;</p>
        <p>
            <asp:Label ID="ord_disp" runat="server" Text="Total Amount Is : "></asp:Label>
        </p>
        <p>
            &nbsp;</p>
    </form>
</body>
</html>

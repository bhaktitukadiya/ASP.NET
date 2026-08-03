<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CheckBoxWithTextBox.aspx.cs" Inherits="CheckBoxDemo.CheckBoxWithTextBox" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:CheckBox ID="cb_pizza" runat="server" AutoPostBack="True" OnCheckedChanged="cb_pizza_CheckedChanged" Text="PIZZA     800" />
            <asp:TextBox ID="tb_pizza" runat="server" Enabled="False" OnTextChanged="TextBox1_TextChanged" TextMode="Number"></asp:TextBox>
        </div>
        <p>
            &nbsp;</p>
        <p>
            <asp:CheckBox ID="cb_burger" runat="server" AutoPostBack="True" OnCheckedChanged="cb_burger_CheckedChanged" Text="BURGER       300" />
            <asp:TextBox ID="tb_burger" runat="server" Enabled="False" OnTextChanged="TextBox2_TextChanged" TextMode="Number"></asp:TextBox>
        </p>
        <p>
            &nbsp;</p>
        <p>
            <asp:CheckBox ID="cb_drink" runat="server" AutoPostBack="True" OnCheckedChanged="cb_drink_CheckedChanged" Text="COLD DRINK         100" />
            <asp:TextBox ID="tb_drink" runat="server" Enabled="False" TextMode="Number"></asp:TextBox>
        </p>
        <p>
            &nbsp;</p>
        <p>
            <asp:Button ID="btn_ord" runat="server" OnClick="btn_ord_Click" Text="ORDER" />
        </p>
        <p>
            &nbsp;</p>
        <p>
            <asp:Label ID="lbl_amount" runat="server"></asp:Label>
        </p>
    </form>
</body>
</html>

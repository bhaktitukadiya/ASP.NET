<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="5_RadioButton.aspx.cs" Inherits="Assignment1.RadioButton" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Label ID="lbl_gen1" runat="server" Text="Select Gender" BackColor="#FFFF99" Font-Bold="True" Font-Size="X-Large"></asp:Label>
            <br />
            <br />
            <asp:RadioButton ID="rb_male" runat="server" AutoPostBack="True" Checked="True" GroupName="gender" Text="Male" />
            <br />
            <asp:RadioButton ID="rb_female" runat="server" AutoPostBack="True" GroupName="gender" Text="Female" />
            <br />
            <asp:RadioButton ID="rb_other" runat="server" GroupName="gender" Text="Other" />
            <br />
            <br />
            <asp:Button ID="btn_sub1" runat="server" OnClick="btn_sub1_Click" Text="Submit" BackColor="#000066" Font-Bold="True" Font-Size="Large" ForeColor="White" />
            <br />
            <br />
            <br />
            <asp:Label ID="lbl_gen2" runat="server" Text="Select Gender" BackColor="#FFFF99" Font-Bold="True" Font-Size="X-Large"></asp:Label>
            <br />
            <br />
            <asp:RadioButtonList ID="RadioButtonList1" runat="server">
                <asp:ListItem Value="M">Male</asp:ListItem>
                <asp:ListItem Value="F">Female</asp:ListItem>
                <asp:ListItem Value="O">Other</asp:ListItem>
            </asp:RadioButtonList>
            <br />
            <asp:Button ID="btn_sub2" runat="server" OnClick="btn_sub2_Click" Text="Submit" BackColor="#000066" Font-Bold="True" Font-Size="Large" ForeColor="White" />
            <br />
        </div>
    </form>
</body>
</html>

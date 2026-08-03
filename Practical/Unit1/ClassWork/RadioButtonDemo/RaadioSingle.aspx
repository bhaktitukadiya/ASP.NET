<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RaadioSingle.aspx.cs" Inherits="RadioButtonDemo.RaadioSingle" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Label ID="lbl_gender" runat="server" Text="Select Gender"></asp:Label>
            <br />
            <asp:RadioButton ID="rb_male" runat="server" GroupName="rg_gender" Text="Male" />
            <br />
            <asp:RadioButton ID="rb_female" runat="server" Checked="True" GroupName="rg_gender" Text="Female" />
            <br />
            <asp:RadioButton ID="rb_other" runat="server" GroupName="rg_gender" Text="Other" />
            <br />
            <asp:Button ID="btn_result" runat="server" OnClick="btn_result_Click" Text="Select" />
            <br />
            <asp:Label ID="lbl_result" runat="server" Text="Result Here"></asp:Label>
        </div>
    </form>
</body>
</html>

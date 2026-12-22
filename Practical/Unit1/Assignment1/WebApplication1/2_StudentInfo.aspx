<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="2_StudentInfo.aspx.cs" Inherits="WebApplication1._2_StudentInfo" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Label ID="lbl_nm" runat="server" Height="50px" Text="Enter  Name          :              "></asp:Label>
            <asp:TextBox ID="txt_nm" runat="server" Height="43px" style="margin-left: 79px" Width="306px"></asp:TextBox>
            <br />
            <asp:Label ID="lbl_en" runat="server" Height="50px" Text="Enrollment Number :          "></asp:Label>
            <asp:TextBox ID="txt_en" runat="server" Height="37px" Width="306px"></asp:TextBox>
            <br />
            <asp:Label ID="lbl_ct" runat="server" Height="50px" Text="City                     :"></asp:Label>
            <asp:TextBox ID="txt_ct" runat="server" Height="36px" style="margin-left: 150px" Width="305px"></asp:TextBox>
            <br />
            <asp:Button ID="btn_rslt" runat="server" Height="42px" OnClick="btn_rslt_Click" style="margin-left: 173px" Text="Submit" Width="127px" />
        </div>
        <p>
            <asp:Label ID="lbl_rslt" runat="server" Text="Result Here"></asp:Label>
        </p>
    </form>
</body>
</html>

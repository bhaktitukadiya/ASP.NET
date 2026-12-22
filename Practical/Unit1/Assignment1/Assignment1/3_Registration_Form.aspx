<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="3_Registration_Form.aspx.cs" Inherits="Assignment1.Registration_Form" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <asp:Panel ID="Panel1" runat="server" Height="268px">
            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
            <br />
            <asp:Label ID="lbl_name" runat="server" Text="First Name :"></asp:Label>
            <asp:TextBox ID="txt_firstname" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfv_firstname" runat="server" ErrorMessage="RequiredFieldValidator" ControlToValidate="txt_firstname" EnableClientScript="False">FirstName Required</asp:RequiredFieldValidator>
            <br />
            <asp:Label ID="Label2" runat="server" Text="Last Name :"></asp:Label>
            <asp:TextBox ID="txt_lastname" runat="server"></asp:TextBox>
            <br />
            <asp:Label ID="lbl_graduation" runat="server" Text="Select Your Graduation "></asp:Label>
            <br />
            <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True">
                <asp:ListItem>10th Pass</asp:ListItem>
                <asp:ListItem>12th Pass</asp:ListItem>
                <asp:ListItem>College Graduation</asp:ListItem>
            </asp:DropDownList>
            <br />
            <br />
            <br />
            <asp:Button ID="btn_submit" runat="server" OnClick="btn_submit_Click" Text="Submit" Width="115px" />
        </asp:Panel>
        <asp:Panel ID="Panel2" runat="server" Height="268px" Visible="False">
            &nbsp;Register College Information<br />
            <br />
            <asp:Label ID="lbl_collegename" runat="server" Text="College Name :"></asp:Label>
            &nbsp;&nbsp;
            <asp:TextBox ID="txt_collegename" runat="server"></asp:TextBox>
            <br />
            <asp:Label ID="Label4" runat="server" Text="Graduation year :"></asp:Label>
            <asp:TextBox ID="txt_year" runat="server"></asp:TextBox>
            <br />
            <br />
            <br />
            <asp:Button ID="btn_college_submit" runat="server" Text="Submit" Width="129px" />
        </asp:Panel>
    </form>
</body>
</html>

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="10_WizardControl.aspx.cs" Inherits="Assignment1.WizardControl" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
      <asp:Wizard ID="Wizard1"
    runat="server"
    OnFinishButtonClick="Wizard1_FinishButtonClick" ActiveStepIndex="0" DisplayCancelButton="True" DisplaySideBar="False" Height="183px" OnCancelButtonClick="Wizard1_CancelButtonClick" Width="396px">

           <WizardSteps>

        <asp:WizardStep ID="Step1"
            runat="server"
            Title="Personal Information">

            Name:
            <asp:TextBox ID="txtName" runat="server"></asp:TextBox>

            <br /><br />

            Age:
            <asp:TextBox ID="txtAge" runat="server"></asp:TextBox>

        </asp:WizardStep>

        <asp:WizardStep ID="Step2"
            runat="server"
            Title="Contact Information">

            Email:
            <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>

            <br /><br />

            Mobile:
            <asp:TextBox ID="txtMobile" runat="server"></asp:TextBox>

            <asp:RequiredFieldValidator ID="rfl_mobile" runat="server" ControlToValidate="txtMobile" ErrorMessage="RequiredFieldValidator" ForeColor="Red">Mobile Number Required</asp:RequiredFieldValidator>

        </asp:WizardStep>

        <asp:WizardStep ID="Step3"
            runat="server"
            Title="Finish">

            Click Finish to submit the information.

        </asp:WizardStep>

    </WizardSteps>

</asp:Wizard>

<asp:Label ID="Label1"
    runat="server"
    ForeColor="Blue"
    Font-Bold="True">
</asp:Label>
    </form>
</body>
</html>

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="15_RegularExpresion.aspx.cs" Inherits="Assignment1._15_RegularExpresion" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
                <h2>Email Validation</h2>

    <table>

        <tr>
            <td>Email:</td>

            <td>
                <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
            </td>

            <td>
                <asp:RegularExpressionValidator
                    ID="revEmail"
                    runat="server"
                    ControlToValidate="txtEmail"
                    ValidationExpression="\w+([-.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                    ErrorMessage="Enter a valid email address"
                    ForeColor="Red">
                </asp:RegularExpressionValidator>
            </td>

        </tr>

        <tr>
            <td></td>

            <td>
                <asp:Button ID="btnSubmit"
                    runat="server"
                    Text="Submit"
                    OnClick="btnSubmit_Click" />
            </td>

        </tr>

        <tr>
            <td colspan="3">
                <asp:Label ID="lblMessage"
                    runat="server"
                    ForeColor="Green">
                </asp:Label>
            </td>
        </tr>

    </table>
        </div>
    </form>
</body>
</html>

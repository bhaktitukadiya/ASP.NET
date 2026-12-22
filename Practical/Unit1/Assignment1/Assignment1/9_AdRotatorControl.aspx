<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="9_AdRotatorControl.aspx.cs" Inherits="Assignment1.AdRotatorControl" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
            <asp:AdRotator
        ID="AdRotator1"
        runat="server"
        AdvertisementFile="Ads.xml"
        Width="300"
        Height="200">
    </asp:AdRotator>
    </form>
</body>
</html>

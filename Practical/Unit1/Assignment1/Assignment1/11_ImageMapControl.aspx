<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="11_ImageMapControl.aspx.cs" Inherits="Assignment1.ImageMapControl" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body style="height: 485px">
    <form id="form1" runat="server">
        <div>
        </div>
        <asp:ImageMap ID="ImageMap1" runat="server" Height="696px"
            ImageUrl="~/upload/2.png">
             <HotSpots>

        <asp:RectangleHotSpot
            Top="50"
            Left="30"
            Bottom="120"
            Right="120"
            NavigateUrl="Delhi.aspx"
            HotSpotMode="Navigate" />

        <asp:CircleHotSpot
            X="220"
            Y="150"
            Radius="40"
            NavigateUrl="Mumbai.aspx"
            HotSpotMode="Navigate" />

    </HotSpots>
        </asp:ImageMap>
    </form>
</body>
</html>

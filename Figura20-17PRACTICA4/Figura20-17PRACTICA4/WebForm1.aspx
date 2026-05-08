<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Figura20_17PRACTICA4.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Figura 20-17 - ListBox con SqlDataSource</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
                 <asp:SqlDataSource
    ID="sdsListBoxProduct"
    runat="server"
    ConnectionString="<%$ ConnectionStrings:SportsPlay %>"
    SelectCommand="SELECT ProductID, Product FROM Product ORDER BY Product;">
</asp:SqlDataSource>

     
            <asp:Label 
                ID="Label1" 
                runat="server" 
                Text="Product" />
            <br />

           
            <asp:ListBox 
                ID="ListBox1" 
                runat="server" 
                DataSourceID="sdsListBoxProduct" 
                DataTextField="Product" 
                DataValueField="ProductID" 
                Rows="7">
            </asp:ListBox>
        </div>
    </form>
</body>
</html>

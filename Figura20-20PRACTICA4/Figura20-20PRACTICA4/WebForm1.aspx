<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Figura20_20PRACTICA4.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Figura 20-20 - Seleccionar Categoría</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
             
            <asp:SqlDataSource 
                ID="sdsDropDownListCategory" 
                runat="server" 
                ConnectionString="Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=SportsPlay;Integrated Security=SSPI" 
                SelectCommand="SELECT CategoryID, Category 
                               FROM Category 
                               ORDER BY Category;">
            </asp:SqlDataSource>

           
            <asp:Label 
                runat="server" 
                Text="Category" />
            <br />
            <asp:DropDownList 
                ID="ddlCategory" 
                runat="server" 
                DataSourceID="sdsDropDownListCategory" 
                DataTextField="Category" 
                DataValueField="CategoryID">
            </asp:DropDownList>
            <br />
            <br />

          
            <asp:Button 
                ID="btnSelect" 
                runat="server" 
                Text="Select" 
                OnClick="btnSelect_Click" />
        </div>
    </form>
</body>
</html>

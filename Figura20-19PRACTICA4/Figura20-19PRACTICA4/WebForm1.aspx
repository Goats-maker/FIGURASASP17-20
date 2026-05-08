<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Figura20_19PRACTICA4.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Figura 20-19 - Filtrado con TextBox</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
             <asp:SqlDataSource 
     ID="sdsListBoxProduct" 
     runat="server" 
     ConnectionString="Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=SportsPlay;Integrated Security=SSPI" 
     SelectCommand="SELECT ProductID, Product 
                    FROM Product 
                    WHERE Product LIKE '%' + @Product + '%'
                    ORDER BY Product;">
     <SelectParameters>
         <asp:ControlParameter 
             ControlID="txtProduct" 
             Direction="Input" 
             Name="Product" 
             PropertyName="Text" 
             Type="String" />
     </SelectParameters>
 </asp:SqlDataSource>

 <asp:Label 
     runat="server" 
     Text="Product" />
 <br />
 <asp:TextBox 
     ID="txtProduct" 
     runat="server" />
 <asp:Button 
     ID="btnFilter" 
     runat="server" 
     Text="Filter" />
 <br />
 <br />
 <asp:ListBox 
     ID="libProduct" 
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

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Figura20_18PRACTICA4.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Figura 20-18 - Filtrado con DropDownList</title>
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

 <asp:SqlDataSource 
     ID="sdsListBoxProduct" 
     runat="server" 
     ConnectionString="Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=SportsPlay;Integrated Security=SSPI" 
     SelectCommand="SELECT ProductID, Product 
                    FROM Product 
                    WHERE CategoryID = @CategoryID 
                    ORDER BY Product;">
     <SelectParameters>
         <asp:ControlParameter 
             ControlID="ddlCategory" 
             Direction="Input" 
             Name="CategoryID" 
             PropertyName="SelectedValue" 
             Type="Int32" />
     </SelectParameters>
 </asp:SqlDataSource>

 <asp:Label 
     runat="server" 
     Text="Category" />
 <br />
 <asp:DropDownList 
     runat="server" 
     ID="ddlCategory" 
     AutoPostBack="true"
     DataSourceID="sdsDropDownListCategory" 
     DataTextField="Category" 
     DataValueField="CategoryID" />
 <br />
 <br />
 <asp:Label 
     runat="server" 
     Text="Product" />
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

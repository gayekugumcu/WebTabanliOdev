<%@ Page Title="" Language="C#" MasterPageFile="~/todo.Master" AutoEventWireup="true" CodeBehind="Raporlar.aspx.cs" Inherits="todo.Raporlar" %>
<%@ Register assembly="Microsoft.ReportViewer.WebForms" namespace="Microsoft.Reporting.WebForms" tagprefix="rsweb" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:Label ID="lblBaslik" runat="server" Text="Görev Raporları" Font-Bold="True" Font-Names="Arial" Font-Size="Large" ForeColor="#333333"></asp:Label>
    <br />
    <asp:Label ID="lblBilgi" runat="server" Text="Görevlerin raporlanmış listesini görüntüleyebilirsiniz." Font-Names="Arial" Font-Size="Small" ForeColor="#333333"></asp:Label> <br />
    <asp:ScriptManager ID="ScriptManager1" runat="server">
    </asp:ScriptManager>
    <br />
    <rsweb:ReportViewer ID="ReportViewer1" runat="server" Height="600px" Width="100%">
    </rsweb:ReportViewer>
</asp:Content>

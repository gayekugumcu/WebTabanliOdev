<%@ Page Title="" Language="C#" MasterPageFile="~/todo.Master" AutoEventWireup="true" CodeBehind="AnaSayfa.aspx.cs" Inherits="todo.AnaSayfa" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:Label ID="lblHosgeldiniz" runat="server" Text="Hoş Geldiniz!" Font-Bold="True" Font-Names="Arial" Font-Overline="False" Font-Size="Large" ForeColor="#333333"></asp:Label>
    &nbsp;&nbsp;&nbsp;&nbsp;
    <br />
    <asp:Label ID="lblAciklama" runat="server" Text="Yapılacakları planlayın ve ilerlemenizi takip edin." Font-Names="Arial" Font-Size="Small" ForeColor="#333333"></asp:Label>
    <br />
    <br />
    <asp:Button ID="btnGorevEkle" runat="server" OnClick="btnGorevEkle_Click" Text="Görev Ekle" Font-Names="Arial" Font-Size="Small" Height="30px" Width="110px" />
    <asp:Button ID="btnGorevlerim" runat="server" OnClick="btnGorevlerim_Click" Text="Görevlerim" Font-Names="Arial" Font-Size="Small" Height="30px" Width="110px" />
</asp:Content>
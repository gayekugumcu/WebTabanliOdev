<%@ Page Title="" Language="C#" MasterPageFile="~/todo.Master" AutoEventWireup="true" CodeBehind="GorevDuzenle.aspx.cs" Inherits="todo.GorevDuzenle" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:Label ID="lblBaslik" runat="server" Text="Görev Düzenle" Font-Bold="True" Font-Names="Arial" Font-Size="Large" ForeColor="#333333"></asp:Label>
    <br />
    <asp:Label ID="lblBilgi" runat="server" Text="Görev bilgilerinizi güncelleyebilirsiniz." Font-Names="Arial" Font-Size="Small" ForeColor="#333333"></asp:Label>
    <br /><br />
    <asp:Label ID="lblGorevAdi" runat="server" Text="Görev Adı" Font-Bold="True" Font-Names="Arial" Font-Size="Small" ForeColor="#333333"></asp:Label>
<br />
<asp:TextBox ID="txtGorevAdi" runat="server" MaxLength="100" Width="300px" Font-Names="Arial" Font-Size="Small" Height="25px"></asp:TextBox>
    <br />
    <asp:RequiredFieldValidator ID="rfvGorevAdi" runat="server" ErrorMessage="Görev adı boş bırakılamaz." ControlToValidate="txtGorevAdi" Display="Dynamic" ForeColor="Red" SetFocusOnError="True" Font-Names="Arial" Font-Size="Small"></asp:RequiredFieldValidator>
<br />
<asp:Label ID="lblGorevAciklamasi" runat="server" Text="Görev Açıklaması" Font-Bold="True" Font-Names="Arial" Font-Size="Small" ForeColor="#333333"></asp:Label>
<br />
<textarea id="txtAciklama" runat="server" cols="39" name="S1" rows="5"></textarea>
<br />
<asp:Button ID="btnGuncelle" runat="server" Text="Güncelle" OnClick="btnGuncelle_Click" Font-Names="Arial" Font-Size="Small" ForeColor="#333333" Height="30px" Width="110px" />
<asp:Button ID="btnIptal" runat="server" Text="İptal" CausesValidation="False" OnClick="btnIptal_Click" Font-Names="Arial" Font-Size="Small" ForeColor="#333333" Height="30px" Width="110px" />
    <br />
    </asp:Content>

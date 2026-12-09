<%@ Page Title="" Language="C#" MasterPageFile="~/todo.Master" AutoEventWireup="true" CodeBehind="Gorevler.aspx.cs" Inherits="todo.Gorevler" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:Label ID="lblBaslik" runat="server" Text="Görevlerim" Font-Bold="True" Font-Names="Arial" Font-Size="Large" ForeColor="#333333"></asp:Label>
    <br />
    <asp:Label ID="lblBilgi" runat="server" Text="Görevlerinizi görüntüleyin ve yönetin." Font-Names="Arial" Font-Size="Small" ForeColor="#333333"></asp:Label> <br /><br />
    <asp:GridView ID="gvGorevler" runat="server" AutoGenerateColumns="False" DataKeyNames="GorevID" OnRowCommand="gvGorevler_RowCommand" BackColor="White" BorderColor="LightGray" BorderStyle="None" BorderWidth="1px" CellPadding="8" ForeColor="Black" Width="700px" Font-Names="Arial" Font-Size="Small" GridLines="Horizontal">
        <Columns>
            <asp:BoundField DataField="GorevAdi" HeaderText="Görev Adı" ReadOnly="True" >
            <ItemStyle HorizontalAlign="Center" />
            </asp:BoundField>
            <asp:BoundField DataField="Aciklama" HeaderText="Açıklama" ReadOnly="True" >
            <ItemStyle HorizontalAlign="Center" />
            </asp:BoundField>
            <asp:TemplateField HeaderText="Durum">
                <EditItemTemplate>
                    <asp:CheckBox ID="CheckBox1" runat="server" Checked='<%# Bind("Durum") %>' />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:CheckBox ID="chkDurum" runat="server" AutoPostBack="True" Checked='<%# Bind("Durum") %>' OnCheckedChanged="chkDurum_CheckedChanged" />
                </ItemTemplate>
                <ItemStyle HorizontalAlign="Center" />
            </asp:TemplateField>
            <asp:TemplateField HeaderText="İşlemler">
                <ItemTemplate>
                    <asp:Button ID="btnDuzenle" runat="server" CausesValidation="False" CommandName="GorevDuzenle" Text="Düzenle" CommandArgument='<%# Container.DataItemIndex %>' Font-Names="Arial" Font-Size="Small" ForeColor="#333333" Height="25px" Width="70px"/>
                    <asp:Button ID="btnSil" runat="server" CausesValidation="False" CommandName="GorevSil" Text="Sil" CommandArgument='<%# Container.DataItemIndex %>' Font-Names="Arial" Font-Size="Small" ForeColor="#333333" Height="25px" Width="75px"/>
                </ItemTemplate>
                <ItemStyle HorizontalAlign="Center" />
            </asp:TemplateField>
        </Columns>
        <FooterStyle BackColor="#CCCC99" ForeColor="Black" />
        <HeaderStyle BackColor="#333333" Font-Bold="True" ForeColor="White" Height="30px" HorizontalAlign="Center" />
        <PagerStyle BackColor="White" ForeColor="Black" HorizontalAlign="Right" />
        <SelectedRowStyle BackColor="#CC3333" Font-Bold="True" ForeColor="White" />
        <SortedAscendingCellStyle BackColor="#F7F7F7" />
        <SortedAscendingHeaderStyle BackColor="#4B4B4B" />
        <SortedDescendingCellStyle BackColor="#E5E5E5" />
        <SortedDescendingHeaderStyle BackColor="#242121" />
    </asp:GridView>
    <asp:Label ID="lblMesaj" runat="server" Font-Names="Arial" Font-Size="Small" ForeColor="Green"></asp:Label>
    </asp:Content>

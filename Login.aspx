<%@ Page Language="VB" MasterPageFile="~/Site.Master" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Login</h2>
    <div class="form-group">
        <asp:Label ID="lblUser" runat="server" Text="Username:" AssociatedControlID="txtUser" />
        <asp:TextBox ID="txtUser" runat="server" CssClass="form-control" />
    </div>
    <div class="form-group">
        <asp:Label ID="lblPass" runat="server" Text="Password:" AssociatedControlID="txtPass" />
        <asp:TextBox ID="txtPass" runat="server" TextMode="Password" CssClass="form-control" />
    </div>
    <div class="form-group">
        <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" CssClass="btn btn-primary" />
    </div>
    <asp:Label ID="lblMessage" runat="server" ForeColor="Red" />

    <script runat="server">
        Protected Sub btnLogin_Click(sender As Object, e As EventArgs)
            Dim user = txtUser.Text.Trim()
            Dim pass = txtPass.Text.Trim()
            If user = "admin" And pass = "password" Then
                Session("User") = user
                Response.Redirect("Default.aspx")
            Else
                lblMessage.Text = "Invalid username or password."
            End If
        End Sub
    </script>
</asp:Content>
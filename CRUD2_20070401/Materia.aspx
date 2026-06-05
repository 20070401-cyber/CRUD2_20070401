<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Materia.aspx.cs" Inherits="CRUD2_20070401.Materia" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
    <style type="text/css">
        .auto-style1 {
            margin-left: 50px;
        }
        .auto-style2 {
            margin-left: 42px;
        }
        .auto-style3 {
            margin-left: 123px;
        }
        .auto-style4 {
            margin-left: 63px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
       <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet" />

<div class="container mt-4">

    <h2 class="text-center mb-4">
        CRUD DE MATERIAS
    </h2>

    <div class="row mb-3">
        <div class="col-md-3">
            <asp:Label ID="Label1" runat="server" Text="Código Materia:"></asp:Label>
        </div>

        <div class="col-md-4">
            <asp:TextBox ID="txtCodigoMateria"
                runat="server"
                CssClass="form-control">
            </asp:TextBox>
        </div>
    </div>

    <div class="row mb-3">
        <div class="col-md-3">
            <asp:Label ID="Label2" runat="server" Text="Nombre Materia:"></asp:Label>
        </div>

        <div class="col-md-4">
            <asp:TextBox ID="txtNombreMateria"
                runat="server"
                CssClass="form-control">
            </asp:TextBox>
        </div>
    </div>

    <div class="row mb-3">
        <div class="col-md-3">
            <asp:Label ID="Label3" runat="server" Text="UV:"></asp:Label>
        </div>

        <div class="col-md-4">
            <asp:TextBox ID="txtUV"
                runat="server"
                CssClass="form-control">
            </asp:TextBox>
        </div>
    </div>

    <div class="row mb-3">
        <div class="col-md-3">
            <asp:Label ID="Label4" runat="server" Text="Prerequisitos:"></asp:Label>
        </div>

        <div class="col-md-4">
            <asp:TextBox ID="txtPrerequisitos"
                runat="server"
                CssClass="form-control">
            </asp:TextBox>
        </div>
    </div>

    <div class="row mb-4">

        <div class="col-md-3"></div>

        <div class="col-md-6">

            <asp:Button ID="btnAgregar"
                runat="server"
                Text="Agregar"
                CssClass="btn btn-primary me-2"
                OnClick="btnInsertar_Click" BackColor="pink" ForeColor="Black" />

            <asp:Button ID="btnEditar"
                runat="server"
                Text="Editar"
                CssClass="btn btn-warning me-2"
                OnClick="btnEditar_Click" BackColor="pink" />

            <asp:Button ID="btnEliminar"
                runat="server"
                Text="Eliminar"
                CssClass="btn btn-danger"
                OnClick="btnEliminar_Click" BackColor="Pink" ForeColor="Black" />

        </div>

    </div>

    <asp:SqlDataSource
        ID="SqlDataSourceMateria"
        runat="server"
        ConnectionString="<%$ ConnectionStrings:SportsPlay %>"
        SelectCommand="SELECT * FROM Materia">
    </asp:SqlDataSource>

    <asp:ListView ID="ListViewMateria"
        runat="server"
        DataSourceID="SqlDataSourceMateria">

        <LayoutTemplate>

            <table class="table table-bordered">

                <thead class="table-secondary">

                    <tr>
                        <th>Código</th>
                        <th>Materia</th>
                        <th>UV</th>
                        <th>Prerequisitos</th>
                    </tr>

                </thead>

                <tbody>
                    <tr runat="server" id="itemPlaceholder"></tr>
                </tbody>

            </table>

        </LayoutTemplate>

        <ItemTemplate>

            <tr>

                <td><%# Eval("CodigoMateria") %></td>

                <td><%# Eval("NombreMateria") %></td>

                <td><%# Eval("UV") %></td>

                <td><%# Eval("Prerequisitos") %></td>

            </tr>

        </ItemTemplate>

    </asp:ListView>

</div>
 </form>
</body>
</html>

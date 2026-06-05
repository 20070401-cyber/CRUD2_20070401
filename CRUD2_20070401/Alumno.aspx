<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Alumno.aspx.cs" Inherits="CRUD2_20070401.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>

<title>CRUD Alumnos</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
      rel="stylesheet" />

    </head>

<body>

<form id="form1" runat="server">

    <div class="container mt-4">

    <h2 class="text-center mb-4">
        CRUD DE ALUMNOS
    </h2>

    <div class="row mb-3">
        <div class="col-md-3">
            <asp:Label ID="Label1" runat="server" Text="Código Alumno:"></asp:Label>
        </div>

        <div class="col-md-4">
            <asp:TextBox ID="txtCodigoAlumno"
                runat="server"
                CssClass="form-control">
            </asp:TextBox>
          
        </div>
    </div>

    <div class="row mb-3">
        <div class="col-md-3">
            <asp:Label ID="Label2" runat="server" Text="Primer Nombre:"></asp:Label>
        </div>

        <div class="col-md-4">
            <asp:TextBox ID="txtPrimerNombre"
                runat="server"
                CssClass="form-control">
            </asp:TextBox>
          
        </div>
    </div>

    <div class="row mb-3">
        <div class="col-md-3">
            <asp:Label ID="Label3" runat="server" Text="Segundo Nombre:"></asp:Label>
        </div>

        <div class="col-md-4">
            <asp:TextBox ID="txtSegundoNombre"
                runat="server"
                CssClass="form-control">
            </asp:TextBox>
        </div>
    </div>

    <div class="row mb-3">
        <div class="col-md-3">
            <asp:Label ID="Label4" runat="server" Text="Primer Apellido:"></asp:Label>
        </div>

        <div class="col-md-4">
            <asp:TextBox ID="txtPrimerApellido"
                runat="server"
                CssClass="form-control">
            </asp:TextBox>
            
        </div>
    </div>

    <div class="row mb-3">
        <div class="col-md-3">
            <asp:Label ID="Label5" runat="server" Text="Segundo Apellido:"></asp:Label>
        </div>

        <div class="col-md-4">
            <asp:TextBox ID="txtSegundoApellido"
                runat="server"
                CssClass="form-control">
            </asp:TextBox>
        </div>
    </div>

    <div class="row mb-3">
        <div class="col-md-3">
            <asp:Label ID="Label6" runat="server" Text="Edad:"></asp:Label>
        </div>

        <div class="col-md-4">
            <asp:TextBox ID="txtEdad"
                runat="server"
                CssClass="form-control">
            </asp:TextBox>
           
        </div>
    </div>

    <div class="row mb-3">
        <div class="col-md-3">
            <asp:Label ID="Label7" runat="server" Text="Dirección:"></asp:Label>
        </div>

        <div class="col-md-4">
            <asp:TextBox ID="txtDireccion"
                runat="server"
                CssClass="form-control">
            </asp:TextBox>
        </div>
    </div>

    <div class="row mb-4">
        <div class="col-md-3"></div>

        <div class="col-md-4">
            <asp:Button ID="btnAgregar"
                runat="server"
                Text="Agregar"
                CssClass="btn btn-primary"
                OnClick="btnInsertar_Click" Height="36px" style="margin-left: 0px" Width="84px" />

            <asp:Button ID="btnEditar"
             runat="server"
             Text="Editar"
             CssClass="btn btn-warning me-2"
             OnClick="btnEditar_Click" style="margin-left: 27px" Width="74px" />

           <asp:Button ID="btnEliminar"
            runat="server"
            Text="Eliminar"
            CssClass="btn btn-danger"
            OnClick="btnEliminar_Click" style="margin-left: 34px" Width="75px" />
        </div>
    </div>

    <asp:SqlDataSource
        ID="SqlDataSourceAlumno"
        runat="server"
        ConnectionString="<%$ ConnectionStrings:SportsPlay %>"
        SelectCommand="SELECT * FROM Alumno">
    </asp:SqlDataSource>

    <asp:ListView ID="ListViewAlumno"
        runat="server"
        DataSourceID="SqlDataSourceAlumno">

        <LayoutTemplate>

            <table class="table table-bordered">

                <thead class="table-secondary">

                    <tr>
                        <th>Código</th>
                        <th>Primer Nombre</th>
                        <th>Primer Apellido</th>
                        <th>Edad</th>
                    </tr>

                </thead>

                <tbody>
                    <tr runat="server" id="itemPlaceholder"></tr>
                </tbody>

            </table>

        </LayoutTemplate>

        <ItemTemplate>

            <tr>

                <td><%# Eval("CodigoAlumno") %></td>

                <td><%# Eval("PrimerNombre") %></td>

                <td><%# Eval("PrimerApellido") %></td>

                <td><%# Eval("Edad") %></td>

            </tr>

        </ItemTemplate>

    </asp:ListView>

</div>
    <br />
    </form>

</body>
</html>
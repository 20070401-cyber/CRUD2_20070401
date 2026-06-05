using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CRUD2_20070401
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        string cadena = ConfigurationManager.ConnectionStrings["SportsPlay"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
             
        }

        protected void btnInsertar_Click(object sender, EventArgs e)
        {

             if (txtCodigoAlumno.Text == "" ||
             txtPrimerNombre.Text == "" ||
             txtPrimerApellido.Text == "" ||
             txtEdad.Text == "")
            {
                return;
            }

            SqlConnection cn = new SqlConnection(cadena);
            string sql = @"INSERT INTO Alumno
            (CodigoAlumno,
             PrimerNombre,
             SegundoNombre,
             PrimerApellido,
             SegundoApellido,
             Edad,
             Direccion)

             VALUES

             (@CodigoAlumno,
              @PrimerNombre,
              @SegundoNombre,
              @PrimerApellido,
              @SegundoApellido,
              @Edad,
              @Direccion)";

            SqlCommand cmd = new SqlCommand(sql, cn);

            cmd.Parameters.AddWithValue("@CodigoAlumno",
                txtCodigoAlumno.Text);

            cmd.Parameters.AddWithValue("@PrimerNombre",
                txtPrimerNombre.Text);

            cmd.Parameters.AddWithValue("@SegundoNombre",
                txtSegundoNombre.Text);

            cmd.Parameters.AddWithValue("@PrimerApellido",
                txtPrimerApellido.Text);

            cmd.Parameters.AddWithValue("@SegundoApellido",
                txtSegundoApellido.Text);

            cmd.Parameters.AddWithValue("@Edad",
                txtEdad.Text);

            cmd.Parameters.AddWithValue("@Direccion",
                txtDireccion.Text);

            cn.Open();
            cmd.ExecuteNonQuery();
            cn.Close();

            ListViewAlumno.DataBind();

            txtCodigoAlumno.Text = "";
            txtPrimerNombre.Text = "";
            txtSegundoNombre.Text = "";
            txtPrimerApellido.Text = "";
            txtSegundoApellido.Text = "";
            txtEdad.Text = "";
            txtDireccion.Text = "";
        }

        protected void btnEditar_Click(object sender, EventArgs e)
        {
            if (txtCodigoAlumno.Text == "")
            {
                return;
            }
            SqlConnection cn = new SqlConnection(cadena);

            string sql = @"UPDATE Alumno
                   SET PrimerNombre=@PrimerNombre,
                       SegundoNombre=@SegundoNombre,
                       PrimerApellido=@PrimerApellido,
                       SegundoApellido=@SegundoApellido,
                       Edad=@Edad,
                       Direccion=@Direccion
                   WHERE CodigoAlumno=@CodigoAlumno";

            SqlCommand cmd = new SqlCommand(sql, cn);

            cmd.Parameters.AddWithValue("@CodigoAlumno", txtCodigoAlumno.Text);
            cmd.Parameters.AddWithValue("@PrimerNombre", txtPrimerNombre.Text);
            cmd.Parameters.AddWithValue("@SegundoNombre", txtSegundoNombre.Text);
            cmd.Parameters.AddWithValue("@PrimerApellido", txtPrimerApellido.Text);
            cmd.Parameters.AddWithValue("@SegundoApellido", txtSegundoApellido.Text);
            cmd.Parameters.AddWithValue("@Edad", txtEdad.Text);
            cmd.Parameters.AddWithValue("@Direccion", txtDireccion.Text);

            cn.Open();
            cmd.ExecuteNonQuery();
            cn.Close();

            ListViewAlumno.DataBind();
        }

        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            if (txtCodigoAlumno.Text == "")
            {
                return;
            }

            SqlConnection cn = new SqlConnection(cadena);

            string sql = @"DELETE FROM Alumno
                   WHERE CodigoAlumno=@CodigoAlumno";

            SqlCommand cmd = new SqlCommand(sql, cn);

            cmd.Parameters.AddWithValue("@CodigoAlumno",
                                        txtCodigoAlumno.Text);

            cn.Open();
            cmd.ExecuteNonQuery();
            cn.Close();

            ListViewAlumno.DataBind();

            txtCodigoAlumno.Text = "";
            txtPrimerNombre.Text = "";
            txtSegundoNombre.Text = "";
            txtPrimerApellido.Text = "";
            txtSegundoApellido.Text = "";
            txtEdad.Text = "";
            txtDireccion.Text = "";
        }
    }
 }
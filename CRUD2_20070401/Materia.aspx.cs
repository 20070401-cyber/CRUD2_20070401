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
    public partial class Materia : System.Web.UI.Page
    {
        string cadena = ConfigurationManager.ConnectionStrings["SportsPlay"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnInsertar_Click(object sender, EventArgs e)
        {
            if (txtCodigoMateria.Text == "" ||
              txtNombreMateria.Text == "" ||
              txtUV.Text == "")
            {
                return;
            }

            SqlConnection cn = new SqlConnection(cadena);

            string sql = @"INSERT INTO Materia
                          (CodigoMateria,
                           NombreMateria,
                           UV,
                           Prerequisitos)
                          VALUES
                          (@CodigoMateria,
                           @NombreMateria,
                           @UV,
                           @Prerequisitos)";

            SqlCommand cmd = new SqlCommand(sql, cn);

            cmd.Parameters.AddWithValue("@CodigoMateria", txtCodigoMateria.Text);
            cmd.Parameters.AddWithValue("@NombreMateria", txtNombreMateria.Text);
            cmd.Parameters.AddWithValue("@UV", txtUV.Text);
            cmd.Parameters.AddWithValue("@Prerequisitos", txtPrerequisitos.Text);

            cn.Open();
            cmd.ExecuteNonQuery();
            cn.Close();

            ListViewMateria.DataBind();

            Limpiar();
        
        }

        protected void btnEditar_Click(object sender, EventArgs e)
        {
            if (txtCodigoMateria.Text == "")
            {
                return;
            }

            SqlConnection cn = new SqlConnection(cadena);

            string sql = @"UPDATE Materia
                           SET NombreMateria=@NombreMateria,
                               UV=@UV,
                               Prerequisitos=@Prerequisitos
                           WHERE CodigoMateria=@CodigoMateria";

            SqlCommand cmd = new SqlCommand(sql, cn);

            cmd.Parameters.AddWithValue("@CodigoMateria", txtCodigoMateria.Text);
            cmd.Parameters.AddWithValue("@NombreMateria", txtNombreMateria.Text);
            cmd.Parameters.AddWithValue("@UV", txtUV.Text);
            cmd.Parameters.AddWithValue("@Prerequisitos", txtPrerequisitos.Text);

            cn.Open();
            cmd.ExecuteNonQuery();
            cn.Close();

            ListViewMateria.DataBind();

            Limpiar();
        }

        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            if (txtCodigoMateria.Text == "")
            {
                return;
            }

            SqlConnection cn = new SqlConnection(cadena);

            string sql = @"DELETE FROM Materia
                           WHERE CodigoMateria=@CodigoMateria";

            SqlCommand cmd = new SqlCommand(sql, cn);

            cmd.Parameters.AddWithValue("@CodigoMateria", txtCodigoMateria.Text);

            cn.Open();
            cmd.ExecuteNonQuery();
            cn.Close();

            ListViewMateria.DataBind();

            Limpiar();
        }

        private void Limpiar()
        {
            txtCodigoMateria.Text = "";
            txtNombreMateria.Text = "";
            txtUV.Text = "";
            txtPrerequisitos.Text = "";
        }
    }
    }

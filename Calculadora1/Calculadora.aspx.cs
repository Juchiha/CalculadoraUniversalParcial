using System;
using System.Web.UI;

namespace Calculadora1
{
    public partial class Calculadora : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Código inicial si se requiere al cargar la página
        }

        protected void btnSumar_Click(object sender, EventArgs e)
        {
            if (ValidarCampos(out double n1, out double n2))
            {
                double resultado = n1 + n2;
                MostrarResultado("El resultado de la suma es: " + resultado, false);
            }
        }

        protected void btnRestar_Click(object sender, EventArgs e)
        {
            if (ValidarCampos(out double n1, out double n2))
            {
                double resultado = n1 - n2;
                MostrarResultado("El resultado de la resta es: " + resultado, false);
            }
        }

        protected void btnMultiplicar_Click(object sender, EventArgs e)
        {
            if (ValidarCampos(out double n1, out double n2))
            {
                double resultado = n1 * n2;
                MostrarResultado("El resultado de la multiplicación es: " + resultado, false);
            }
        }

        protected void btnDividir_Click(object sender, EventArgs e)
        {
            if (ValidarCampos(out double n1, out double n2))
            {   
                if (n2 == 0)
                {
                    MostrarResultado("Error: No es posible dividir entre cero.", true);
                }
                else
                {
                    double resultado = n1 / n2;
                    MostrarResultado("El resultado de la división es: " + resultado, false);
                }
            }
        }

        /*Potencia*/
        protected void btnPotencia_Click(object sender, EventArgs e)
        {
            if (ValidarCampos(out double n1, out double n2))
            {
                double resultado = Math.Pow(n1, n2);
                if (double.IsNaN(resultado) || double.IsInfinity(resultado))
                {
                    MostrarResultado("Sea serio mi llave, ni las matemáticas saben qué hacer con eso.", true);
                    return;
                }
                MostrarResultado("El resultado de la potencia es: " + resultado, false);
            }
        }

        /*Radicacion, la raiz debe ir en la segunda caja de texto, sea 2, 3, 4 etc*/
        protected void btnRaiz_Click(object sender, EventArgs e)
        {
            if (ValidarCampos(out double numero, out double indice))
            {
                if (indice == 0)
                {
                    MostrarResultado("Error: El índice de la raíz no puede ser cero.", true);
                    return;
                }

                double resultado = Math.Pow(numero, 1.0 / indice);

                if (double.IsNaN(resultado) || double.IsInfinity(resultado))
                {
                    MostrarResultado("Sea serio mi llave, ni las matemáticas saben qué hacer con eso.", true);
                    return;
                }

                MostrarResultado("El resultado de la raíz es: " + resultado, false);
            }
        }

        /**Esta es la validacion original***/  
        /*private bool ValidarCampos()
        {
            if (string.IsNullOrEmpty(txtNum1.Text) || string.IsNullOrEmpty(txtNum2.Text))
            {
                MostrarResultado("Por favor, ingrese ambos números.", true);
                return false;
            }
            return true;
        }*/
        /*La modifique para que no permitiera letras y estuviera más robusta*/
        private bool ValidarCampos(out double n1, out double n2)
        {
            n1 = 0;
            n2 = 0;

            if (string.IsNullOrWhiteSpace(txtNum1.Text) ||
                string.IsNullOrWhiteSpace(txtNum2.Text))
            {
                MostrarResultado("Por favor, ingrese ambos números.", true);
                return false;
            }

            if (!double.TryParse(txtNum1.Text, out n1))
            {
                MostrarResultado("El primer valor no es un número válido.", true);
                return false;
            }

            if (!double.TryParse(txtNum2.Text, out n2))
            {
                MostrarResultado("El segundo valor no es un número válido.", true);
                return false;
            }

            return true;
        }

        private void MostrarResultado(string mensaje, bool esError)
        {
            lblResultado.Text = mensaje;
            if (esError)
            {
                lblResultado.ForeColor = System.Drawing.Color.Red;
            }
            else
            {
                lblResultado.ForeColor = System.Drawing.Color.DarkGreen;
            }
        }
    }
}
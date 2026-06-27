using System;
using System.Collections.Generic;
using System.Net.Http;
using System.Text.Json;
using System.Threading.Tasks;
using System.Web.UI;
using Calculadora1.Services;

namespace Calculadora1
{   
    public partial class Calculadora : System.Web.UI.Page
    {
        private readonly ConversionService _conversionService = new ConversionService();
        protected void Page_Load(object sender, EventArgs e)
        {
            // Código inicial si se requiere al cargar la página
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

        protected async void btnConvertir_Click(object sender, EventArgs e)
        {
            string tipo = hdTipoConversion.Value;

            if (string.IsNullOrWhiteSpace(txtNum1.Text))
            {
                MostrarResultado("Debe ingresar un valor para convertir.", true);
                return;
            }

            double valor;

            if (!double.TryParse(txtNum1.Text, out valor))
            {
                MostrarResultado("El valor ingresado no es válido.", true);
                return;
            }


            string origen = hdOrigen.Value;
            string destino = hdDestino.Value;

            double resultado = await _conversionService.Convertir(tipo, valor, origen, destino);

            MostrarResultado("El resultado es "+ resultado.ToString()+ " " + destino, true);
        }

    }
}
using System;
using System.Collections.Generic;
using System.Net.Http;
using System.Text.Json;
using System.Threading.Tasks;

namespace Calculadora1.Services
{
    public class ConversionService
    {
        /*Metodos para Convertir*/
        public async Task<double> Convertir(string tipo, double valor, string origen, string destino)
        {
            switch (tipo)
            {
                case "temperatura":
                    return ConvertirTemperatura(valor, origen, destino);

                case "peso":
                    return ConvertirPeso(valor, origen, destino);

                case "longitud":
                    return ConvertirLongitud(valor, origen, destino);

                case "volumen":
                    return ConvertirVolumen(valor, origen, destino);

                case "tiempo":
                    return ConvertirTiempo(valor, origen, destino);

                case "moneda":
                    return await ConvertirMoneda(valor, origen, destino);

                default:
                    throw new Exception("Tipo de conversión inválido");
            }
        }
        private double ConvertirLongitud(double valor, string origen, string destino)
        {
            Dictionary<string, double> factores = new Dictionary<string, double>() { { "mm", 0.001 }, { "cm", 0.01 }, { "m", 1 }, { "km", 1000 } };
            double metros = valor * factores[origen];
            return metros / factores[destino];

        }

        private double ConvertirPeso(double valor, string origen, string destino)
        {
            Dictionary<string, double> factores = new Dictionary<string, double>() { { "mg", 0.000001 }, { "g", 0.001 }, { "kg", 1 }, { "t", 1000 } };

            double kilos = valor * factores[origen];

            return kilos / factores[destino];
        }

        private double ConvertirTemperatura(double valor, string origen, string destino)
        {
            if (origen == destino)
                return valor;

            // Celsius
            if (origen == "C" && destino == "F")
                return (valor * 9.0 / 5.0) + 32;

            if (origen == "C" && destino == "K")
                return valor + 273.15;

            // Fahrenheit
            if (origen == "F" && destino == "C")
                return (valor - 32) * 5.0 / 9.0;

            if (origen == "F" && destino == "K")
                return ((valor - 32) * 5.0 / 9.0) + 273.15;

            // Kelvin
            if (origen == "K" && destino == "C")
                return valor - 273.15;

            if (origen == "K" && destino == "F")
                return ((valor - 273.15) * 9.0 / 5.0) + 32;

            throw new Exception("Conversión no soportada.");
        }

        private double ConvertirVolumen(double valor, string origen, string destino)
        {
            Dictionary<string, double> factores = new Dictionary<string, double>() { { "ml", 0.001 }, { "l", 1 }, { "m3", 1000 }, { "gal", 3.78541 } };

            if (!factores.ContainsKey(origen))
                throw new Exception("Unidad origen inválida: " + origen);

            if (!factores.ContainsKey(destino))
                throw new Exception("Unidad destino inválida: " + destino);

            double litros = valor * factores[origen];

            return litros / factores[destino];
        }

        private double ConvertirTiempo(double valor, string origen, string destino)
        {
            Dictionary<string, double> factores = new Dictionary<string, double>()
            {
                { "seg", 1 },
                { "min", 60 },
                { "h", 3600 },
                { "d", 86400 }
            };

            if (!factores.ContainsKey(origen))
                throw new Exception("Unidad origen inválida: " + origen);

            if (!factores.ContainsKey(destino))
                throw new Exception("Unidad destino inválida: " + destino);

            double segundos = valor * factores[origen];

            return segundos / factores[destino];
        }

        private async Task<double> ConvertirMoneda(double valor, string origen, string destino)
        {
            using (HttpClient client = new HttpClient())
            {
                string url = $"https://api.frankfurter.app/latest?from={origen}&to={destino}";

                string json = await client.GetStringAsync(url);

                using (JsonDocument doc = JsonDocument.Parse(json))
                {
                    double tasa = doc.RootElement
                                     .GetProperty("rates")
                                     .GetProperty(destino)
                                     .GetDouble();

                    return valor * tasa;
                }
            }
        }
    }
}
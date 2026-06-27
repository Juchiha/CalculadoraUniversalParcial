<%@ Page Language="C#" Async="true" EnableEventValidation="false" AutoEventWireup="true" CodeBehind="Calculadora.aspx.cs" Inherits="Calculadora1.Calculadora" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Calculadora Web - Desarrollo Web II</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, sans-serif;
            background: linear-gradient(135deg, #667eea, #764ba2);
            min-height: 100vh;
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .contenedor {
            background: white;
            width: 550px;
            padding: 35px;
            border-radius: 20px;
            box-shadow: 0 15px 40px rgba(0,0,0,0.2);
        }

        h2 {
            text-align: center;
            color: #2d3748;
            margin-bottom: 25px;
            font-size: 28px;
        }

        .campo {
            margin-bottom: 18px;
        }

        .campo label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #4a5568;
        }

        .txt-input {
            width: 100%;
            padding: 12px;
            border: 2px solid #e2e8f0;
            border-radius: 10px;
            font-size: 15px;
            transition: all 0.3s;
            box-sizing: border-box;
        }

        .txt-input:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 8px rgba(102,126,234,.3);
        }

        .bloque-botones {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 10px;
            margin: 20px 0;
        }

        .bloque-boton-convertir {
            grid-template-columns: repeat(3, 1fr);
            gap: 10px;
            margin: 20px 0;
        }


        .btn-operacion {
            background: linear-gradient(135deg,#667eea,#764ba2);
            color: white;
            border: none;
            padding: 12px;
            border-radius: 10px;
            font-weight: 600;
            cursor: pointer;
            transition: all .25s ease;
        }

        .btn-operacion:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102,126,234,.4);
        }

        .btn-operacion:active {
            transform: translateY(0);
        }

        .btn-convertir {
            background: linear-gradient(135deg,#00c853,#00e676);
            font-size: 18px;
        }

        .resultado-caja {
            margin-top: 20px;
            background: #f8fafc;
            border: 2px solid #e2e8f0;
            border-radius: 12px;
            padding: 20px;
            text-align: center;
        }

        .resultado-caja span {
            font-size: 22px;
            font-weight: bold;
            color: #2d3748;
        }

        .btn-convertir {
            width: 100%;
            padding: 18px;
            font-size: 20px;
            font-weight: bold;
            background: linear-gradient(135deg,#00c853,#00e676);
            border-radius: 12px;
        }

        .btn-limpiar {
            width: 100%;
            padding: 18px;
            font-size: 20px;
            font-weight: bold;
            border-radius: 12px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager runat="server" EnablePageMethods="true" />
        <div class="contenedor">
            <h2>Calculadora Web II - Longitudes</h2>
             <div class="bloque-botones">
                 <asp:Button ID="btnTemperatura" runat="server" Text="Temperatura" CssClass="btn-operacion"    OnClientClick="cargarTemperaturas(); return false;"  />
                 <asp:Button ID="btnLongitud" runat="server" Text="Longitud" CssClass="btn-operacion" OnClientClick="cargarLongitudes(); return false;"/>
                 <asp:Button ID="btnPeso" runat="server" Text="Peso" CssClass="btn-operacion" OnClientClick="cargarPesos(); return false;"/>
             </div>
             <div class="bloque-botones">
                 <asp:Button ID="btnVolumen" runat="server" Text="Volumen" CssClass="btn-operacion" OnClientClick="cargarVolumenes(); return false;" />
                  <asp:Button ID="btnTiempo" runat="server" Text="Tiempo" CssClass="btn-operacion" OnClientClick="cargarTiempos(); return false;"/>
                  <asp:Button ID="btnMoneda" runat="server" Text="Moneda" CssClass="btn-operacion"  OnClientClick="cargarMonedas(); return false;" />
             </div>

            <div class="campo">
                <asp:Label ID="lblNum1" runat="server" Text="Valor a Convertir:"></asp:Label>
                <asp:TextBox ID="txtNum1" runat="server" CssClass="txt-input" TextMode="Number" step="any"></asp:TextBox>
            </div>
            
            <div class="campo">
                <asp:Label ID="lblNum2" runat="server" Text="Desde"></asp:Label>
                <asp:DropDownList ID="medidasAConvertir" CssClass="txt-input" runat="server">
     
                </asp:DropDownList>
            </div>
            <div class="campo">
                <asp:Label ID="Label1" runat="server" Text="a"></asp:Label>
                <asp:DropDownList ID="medidasCambio" CssClass="txt-input" runat="server">
                    
                </asp:DropDownList>
            </div>
            <div class="bloque-boton-convertir">
                <asp:Button ID="btnConvertir" runat="server" Text="Convertir" CssClass="btn-operacion btn-convertir" OnClientClick="actualizarHidden();" OnClick="btnConvertir_Click" />
            </div>
            <div class="bloque-boton-convertir">
                 <asp:Button ID="Button2" runat="server" Text="Limpiar" CssClass="btn-operacion btn-limpiar" OnClientClick="limpiarDatos();"/>
            </div>
            
            <div class="resultado-caja">
                <asp:HiddenField ID="hdTipoConversion" runat="server" />
                <asp:HiddenField ID="hdOrigen" runat="server" />
                <asp:HiddenField ID="hdDestino" runat="server" />
                <asp:Label ID="lblResultado" runat="server" Font-Bold="True" ForeColor="#333333" Text="Esperando operación..."></asp:Label>
            </div>
        </div>
    </form>
    <script type="text/javascript">

        

        /** Nolque de funciones de limpieza y asignacion*/
        function limpiarDatos() {
            let lista1 = document.getElementById('<%= medidasAConvertir.ClientID %>');
            let lista2 = document.getElementById('<%= medidasCambio.ClientID %>');

            lista1.innerHTML = "";
            lista2.innerHTML = "";
            document.getElementById('<%= hdOrigen.ClientID %>').value = "";
            document.getElementById('<%= txtNum1.ClientID %>').value = "";

        }
        function actualizarHidden() {

            var origen = document.getElementById('<%= medidasAConvertir.ClientID %>');
            var destino = document.getElementById('<%= medidasCambio.ClientID %>');

            document.getElementById('<%= hdOrigen.ClientID %>').value = origen.value;
            document.getElementById('<%= hdDestino.ClientID %>').value = destino.value;
        }


        /* Bloque de listas */
        function llenarListas(opciones) {

            let lista1 = document.getElementById('<%= medidasAConvertir.ClientID %>');
            let lista2 = document.getElementById('<%= medidasCambio.ClientID %>');

            lista1.innerHTML = "";
            lista2.innerHTML = "";

            opciones.forEach(opcion => {

                let op1 = document.createElement("option");
                op1.value = opcion.value;
                op1.text = opcion.text;

                let op2 = document.createElement("option");
                op2.value = opcion.value;
                op2.text = opcion.text;

                lista1.appendChild(op1);
                lista2.appendChild(op2);
            });
        }

        function cargarTemperaturas() {
            document.getElementById('<%= hdTipoConversion.ClientID %>').value = "temperatura";
            llenarListas([
                { value: "C", text: "Celsius" },
                { value: "F", text: "Fahrenheit" },
                { value: "K", text: "Kelvin" }
            ]);
        }

        function cargarMonedas() {
            document.getElementById('<%= hdTipoConversion.ClientID %>').value = "moneda";
            llenarListas([
                { value: "COP", text: "Peso Colombiano" },
                { value: "USD", text: "Dólar" },
                { value: "EUR", text: "Euro" }
            ]);
        }

        function cargarLongitudes() {
            document.getElementById('<%= hdTipoConversion.ClientID %>').value = "longitud";
            llenarListas([
                { value: "mm", text: "Milímetro" },
                { value: "cm", text: "Centímetro" },
                { value: "m", text: "Metro" },
                { value: "km", text: "Kilómetro" }
            ]);
        }

        function cargarPesos() {
            document.getElementById('<%= hdTipoConversion.ClientID %>').value = "peso";
            llenarListas([
                { value: "mg", text: "Miligramo" },
                { value: "g", text: "Gramo" },
                { value: "kg", text: "Kilogramo" },
                { value: "t", text: "Tonelada" }
            ]);
        }

        function cargarVolumenes() {
            document.getElementById('<%= hdTipoConversion.ClientID %>').value = "volumen";
            llenarListas([
                { value: "ml", text: "Mililitro" },
                { value: "l", text: "Litro" },
                { value: "m3", text: "Metro cúbico" },
                { value: "gal", text: "Galón" }
            ]);
        }

        function cargarTiempos() {
            document.getElementById('<%= hdTipoConversion.ClientID %>').value = "tiempo";
            llenarListas([
                { value: "seg", text: "Segundo" },
                { value: "min", text: "Minuto" },
                { value: "h", text: "Hora" },
                { value: "d", text: "Día" }
            ]);
        }
    </script>
</body>
</html>
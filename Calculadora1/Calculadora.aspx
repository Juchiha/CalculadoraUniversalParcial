<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Calculadora.aspx.cs" Inherits="Calculadora1.Calculadora" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <title>Calculadora Web - Desarrollo Web II</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f9;
            padding: 40px;
        }
        .contenedor {
            background-color: #ffffff;
            max-width: 400px;
            margin: 0 auto;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        h2 {
            color: #333;
            text-align: center;
            margin-bottom: 25px;
        }
        .campo {
            margin-bottom: 15px;
        }
        .campo label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #555;
        }
        .txt-input {
            width: 100%;
            padding: 10px;
            box-sizing: border-box;
            border: 1px solid #ccc;
            border-radius: 4px;
            font-size: 16px;
        }
        .bloque-botones {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 10px;
            margin: 25px 0;
        }
        .btn-operacion {
            padding: 12px;
            font-size: 18px;
            font-weight: bold;
            background-color:  #ff746c;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            transition: background-color 0.2s;
        }
        .btn-operacion:hover {
            background-color: #b81414;
        }
        .resultado-caja {
            text-align: center;
            padding: 15px;
            background-color: #e9ecef;
            border-radius: 4px;
            min-height: 24px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="contenedor">
            <h2>Calculadora Web II</h2>
            
            <div class="campo">
                <asp:Label ID="lblNum1" runat="server" Text="Primer Número:"></asp:Label>
                <asp:TextBox ID="txtNum1" runat="server" CssClass="txt-input" TextMode="Number" step="any"></asp:TextBox>
            </div>
            
            <div class="campo">
                <asp:Label ID="lblNum2" runat="server" Text="Segundo Número:"></asp:Label>
                <asp:TextBox ID="txtNum2" runat="server" CssClass="txt-input" TextMode="Number" step="any"></asp:TextBox>
            </div>
            
            <div class="bloque-botones">
                <asp:Button ID="btnSumar" runat="server" Text="+" CssClass="btn-operacion" OnClick="btnSumar_Click" />
                <asp:Button ID="btnRestar" runat="server" Text="-" CssClass="btn-operacion" OnClick="btnRestar_Click" />
                <asp:Button ID="btnMultiplicar" runat="server" Text="×" CssClass="btn-operacion" OnClick="btnMultiplicar_Click" />
            </div>
             <div class="bloque-botones">
                <asp:Button ID="btnDividir" runat="server" Text="÷" CssClass="btn-operacion" OnClick="btnDividir_Click" />
                 <asp:Button ID="btnPotencia" runat="server" Text="^" CssClass="btn-operacion" OnClick="btnPotencia_Click" />
                 <asp:Button ID="btnReadicar" runat="server" Text="√" CssClass="btn-operacion" OnClick="btnRaiz_Click" />
             </div>
            
            <div class="resultado-caja">
                <asp:Label ID="lblResultado" runat="server" Font-Bold="True" ForeColor="#333333" Text="Esperando operación..."></asp:Label>
            </div>
        </div>
    </form>
</body>
</html>
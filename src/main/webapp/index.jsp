<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>PuntoParkU | Registro Completo</title>
    <style>
            body {
                text-align: center
                background-color: #eef2f3;
                display: flex;
                flexbox: wrath;
                justify-content: center;
                align-items: center;
                height: 100vh;
                margin: 0;
            }
            .card {
                background: white;
                padding: 40px;
                border-radius: 12px;
                box-shadow: 0 10px 25px rgba(0,0,0,0.1);
                width: 400px;
            }
            input, select {
                width: 100%;
                padding: 12px;
                margin-top: 8px;
                border: 1px solid #ccc;
                border-radius: 6px;
                box-sizing: border-box;
                font-size: 14px;
            }
            button {
                width: 100%;
                background-color: #27ae60;
                color: white;
                border: solid 2px black;
                margin-top: 30px;
                cursor: pointer;
                font-size: 16px;
                font-weight: bold;
                transition: background 0.3s ease;
            }
            button:hover { background-color: #219150; }
            .success-msg { color: #27ae60; text-align: center; margin-top: 15px; font-weight: bold; }
        </style>
</head>
<body>

<div class="card">
    <h2>Registro PuntoParkU</h2>
    <form action="VehiculoServlet" method="POST" class="grid-form">

        <div class="full-width">
            <label>Placa</label>
            <input type="text" name="placa" placeholder="Ej: ABC123" required>
        </div>

        <div>
            <label>Tipo</label>
            <select name="tipo">
                <option value="Carro">Carro</option>
                <option value="Moto">Moto</option>
                <option value="Bicicleta">Bicicleta</option>
            </select>
        </div>

        <div>
            <label>Marca</label>
            <input type="text" name="marca" placeholder="Ej: Toyota">
        </div>

        <div>
            <label>Color</label>
            <input type="text" name="color" placeholder="Ej: Rojo">
        </div>

        <div>
            <label>Año Modelo</label>
            <input type="number" name="anio" placeholder="2024" min="1900" max="2026">
        </div>

        <div class="full-width">
            <label>ID Propietario (Cliente)</label>
            <input type="number" name="idCliente" required>
        </div>

        <button type="submit" class="full-width">Registrar Vehículo</button>
    </form>
</body>
</html>
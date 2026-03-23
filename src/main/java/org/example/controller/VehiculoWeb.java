package org.example.controller;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.example.dao.VehiculoDAO;
import org.example.model.Vehiculo;
import java.io.IOException;

@WebServlet("/VehiculoServlet")
public class VehiculoWeb extends HttpServlet {

    private VehiculoDAO dao = new VehiculoDAO();

    @Override protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String placa = request.getParameter("placa");
        String tipo = request.getParameter("tipo");
        String marca = request.getParameter("marca");
        String color = request.getParameter("color");
        int anio = Integer.parseInt(request.getParameter("anio"));
        int idCliente = Integer.parseInt(request.getParameter("idCliente"));

        Vehiculo v = new Vehiculo(placa, tipo, marca, color, anio, idCliente);
        dao.registrarVehiculo(v);

        response.sendRedirect("index.jsp?msg=exito");
    }
}
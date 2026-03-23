package org.example;

import org.example.dao.VehiculoDAO;
import org.example.model.Vehiculo;

public class Main {
    public static void main(String[] args) {
        VehiculoDAO dao = new VehiculoDAO();

        Vehiculo prueba = new Vehiculo("SENA789", "Moto", "Yamaha", 1);
        dao.registrarVehiculo(prueba);

        dao.listarVehiculos();

        dao.actualizarTipoVehiculo("SENA789", "Carro");

        dao.listarVehiculos();

        dao.eliminarVehiculo("SENA789");

        dao.listarVehiculos();
    }
}
package org.example.dao;

import org.example.config.Conexion;
import org.example.model.Vehiculo;
import java.sql.*;

public class VehiculoDAO {

    public void registrarVehiculo(Vehiculo v) {
        String sql = "INSERT INTO Vehiculo (placa, tipo, marca, color, anio, id_cliente) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, v.getPlaca());
            ps.setString(2, v.getTipo());
            ps.setString(3, v.getMarca());
            ps.setString(4, v.getColor());
            ps.setInt(5, v.getAnio());
            ps.setInt(6, v.getIdCliente());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void listarVehiculos() {
        String sql = "SELECT * FROM Vehiculo";
        try (Connection con = Conexion.conectar();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            System.out.println("\n--- LISTA DE VEHÍCULOS ---");
            while (rs.next()) {
                System.out.println("Placa: " + rs.getString("placa") + " | Marca: " + rs.getString("marca"));
            }
        } catch (SQLException e) {
            System.out.println("Error al listar: " + e.getMessage());
        }
    }

    public void actualizarTipoVehiculo(String placa, String nuevoTipo) {
        String sql = "UPDATE Vehiculo SET tipo = ? WHERE placa = ?";
        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, nuevoTipo);
            ps.setString(2, placa);
            ps.executeUpdate();
            System.out.println("Actualizado exitoso.");
        } catch (SQLException e) {
            System.out.println("Error al actualizar: " + e.getMessage());
        }
    }

    public void eliminarVehiculo(String placa) {
        String sql = "DELETE FROM Vehiculo WHERE placa = ?";
        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, placa);
            ps.executeUpdate();
            System.out.println("Eliminado exitoso.");
        } catch (SQLException e) {
            System.out.println("Error al eliminar: " + e.getMessage());
        }
    }
}
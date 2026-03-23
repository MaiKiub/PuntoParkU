package org.example.model;

public class Vehiculo {
    private String placa;
    private String tipo;
    private String marca;
    private int idCliente;

    public Vehiculo(String placa, String tipo, String marca, int idCliente) {
        this.placa = placa;
        this.tipo = tipo;
        this.marca = marca;
        this.idCliente = idCliente;
    }

    public String getPlaca() { return placa; }
    public String getTipo() { return tipo; }
    public String getMarca() { return marca; }
    public int getIdCliente() { return idCliente; }
}
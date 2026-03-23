package org.example.model;

public class Vehiculo {
    private String placa;
    private String tipo;
    private String marca;
    private String color;
    private int anio;
    private int idCliente;

    public Vehiculo(String placa, String tipo, String marca, String color, int anio, int idCliente) {
        this.placa = placa;
        this.tipo = tipo;
        this.marca = marca;
        this.color = color;
        this.anio = anio;
        this.idCliente = idCliente;
    }

    public String getPlaca() { return placa; }
    public String getTipo() { return tipo; }
    public String getMarca() { return marca; }
    public String getColor() { return color; }
    public int getAnio() { return anio; }
    public int getIdCliente() { return idCliente; }
}
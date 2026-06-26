package com.delivery.domain;

public class Pedido {

    private int id;
    private String cliente;
    private String estado;
    private String delivery;

    public Pedido() {
    }

    public Pedido(int id, String cliente, String estado, String delivery) {
        this.id = id;
        this.cliente = cliente;
        this.estado = estado;
        this.delivery = delivery;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getCliente() {
        return cliente;
    }

    public void setCliente(String cliente) {
        this.cliente = cliente;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public String getDelivery() {
        return delivery;
    }

    public void setDelivery(String delivery) {
        this.delivery = delivery;
    }
}
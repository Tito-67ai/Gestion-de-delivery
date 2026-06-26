package com.delivery.service;

import java.util.ArrayList;
import java.util.List;

import com.delivery.domain.Pedido;

public class PedidoService {

    private List<Pedido> pedidos = new ArrayList<>();

    public PedidoService() {

        pedidos.add(new Pedido(1, "Damian", "Pendiente", "Sin asignar"));
        pedidos.add(new Pedido(2, "Juan", "Pendiente", "Sin asignar"));
        pedidos.add(new Pedido(3, "Pedro", "Entregado", "Lucas"));
    }

    public List<Pedido> listarPedidos() {
        return pedidos;
    }
        public void entregarPedido(int id) {

            for (Pedido pedido : pedidos) {

                if (pedido.getId() == id) {

                    pedido.setEstado("Entregado");
                }
            }
        
    }
        public List<Pedido> listarPedidosDelivery(String delivery) {

            List<Pedido> resultado = new ArrayList<>();

            for (Pedido pedido : pedidos) {

                if (pedido.getDelivery().equalsIgnoreCase(delivery)) {

                    resultado.add(pedido);
                }
            }

            return resultado;
        }
        
        public void asignarDelivery(int id, String delivery) {

            for (Pedido pedido : pedidos) {

                if (pedido.getId() == id) {

                    pedido.setDelivery(delivery);
                }
            }
        }
}
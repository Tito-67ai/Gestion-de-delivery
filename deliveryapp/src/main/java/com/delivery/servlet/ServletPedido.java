package com.delivery.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.io.BufferedReader;

import com.delivery.service.PedidoService;
import com.google.gson.Gson;
import com.delivery.domain.Usuario;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/pedidos")
public class ServletPedido extends HttpServlet {

    private static final long serialVersionUID = 1L;

    PedidoService service = new PedidoService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");

        HttpSession session = request.getSession();

        Usuario usuario = (Usuario) session.getAttribute("usuario");

        Gson gson = new Gson();

        String json = "";

        if (usuario.getRol().equals("ADMIN")) {

            json = gson.toJson(service.listarPedidos());

        } else {

            json = gson.toJson(
                    service.listarPedidosDelivery(
                            usuario.getUsuario()));
        }

        PrintWriter out = response.getWriter();

        out.print(json);

        out.flush();
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        int id = Integer.parseInt(request.getParameter("id"));

        if (accion.equals("entregar")) {

            service.entregarPedido(id);
        }

        if (accion.equals("asignar")) {

            String delivery = request.getParameter("delivery");

            service.asignarDelivery(id, delivery);
        }

        response.getWriter().print("OK");
    }
}
package com.delivery.servlet;

import java.io.IOException;

import com.delivery.domain.Usuario;
import com.delivery.service.UsuarioService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    UsuarioService service = new UsuarioService();

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String usuario = request.getParameter("usuario");

        String password = request.getParameter("password");

        Usuario u = service.login(usuario, password);

        if (u != null) {

            HttpSession session = request.getSession();

            session.setAttribute("usuario", u);

            response.sendRedirect("index.jsp");

        } else {

            response.sendRedirect("login.jsp");
        }
    }
}
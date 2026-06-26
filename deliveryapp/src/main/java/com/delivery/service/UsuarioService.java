package com.delivery.service;

import java.util.ArrayList;
import java.util.List;

import com.delivery.domain.Usuario;

public class UsuarioService {

    private List<Usuario> usuarios = new ArrayList<>();

    public UsuarioService() {

        usuarios.add(new Usuario("admin", "123", "ADMIN"));

        usuarios.add(new Usuario("lucas", "123", "DELIVERY"));

        usuarios.add(new Usuario("juan", "123", "DELIVERY"));
    }

    public Usuario login(String usuario, String password) {

        for (Usuario u : usuarios) {

            if (u.getUsuario().equals(usuario)
                    && u.getPassword().equals(password)) {

                return u;
            }
        }

        return null;
    }
}
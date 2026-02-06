package com.miapp.controllers;

import Datos.UsuarioDAO;
import Entidades.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet(name = "LoginServlet", urlPatterns = { "/login" })
public class LoginServlet extends HttpServlet {
    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/views/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || email.isBlank() || password == null || password.isBlank()) {
            request.setAttribute("error", "Ingrese su email y contraseña");
            request.getRequestDispatcher("/views/login.jsp").forward(request, response);
            return;
        }

        try {
            Usuario usuario = usuarioDAO.obtenerPorCorreo(email.trim());
            if (usuario == null || !"ACTIVO".equalsIgnoreCase(usuario.getEstado())) {
                request.setAttribute("error", "Credenciales inválidas");
                request.getRequestDispatcher("/views/login.jsp").forward(request, response);
                return;
            }

            if (!password.equals(usuario.getPasswordHash())) {
                request.setAttribute("error", "Credenciales inválidas");
                request.getRequestDispatcher("/views/login.jsp").forward(request, response);
                return;
            }

            request.getSession(true).setAttribute("usuario", usuario);
            response.sendRedirect(request.getContextPath() + "/listar");
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Error de base de datos");
            request.getRequestDispatcher("/views/login.jsp").forward(request, response);
        }
    }

}

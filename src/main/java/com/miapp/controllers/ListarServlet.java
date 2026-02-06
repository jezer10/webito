package com.miapp.controllers;

import Entidades.Estudiante;
import Negocio.EstudianteService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "ListarServlet", urlPatterns = { "/listar" })
public class ListarServlet extends HttpServlet {
    private EstudianteService service = new EstudianteService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            List<Estudiante> lista = service.listarEstudiantes();
            request.setAttribute("estudiantes", lista);
            request.getRequestDispatcher("WEB-INF/views/lista.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al listar estudiantes: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}

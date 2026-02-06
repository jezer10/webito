package com.miapp.controllers;

import Negocio.EstudianteService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "EliminarServlet", urlPatterns = { "/eliminar" })
public class EliminarServlet extends HttpServlet {
    private EstudianteService service = new EstudianteService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int idEstudiante = Integer.parseInt(request.getParameter("id"));
            service.eliminarEstudiante(idEstudiante);

            request.setAttribute("mensaje", "Estudiante eliminado correctamente");
            response.sendRedirect(request.getContextPath() + "/listar");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al eliminar estudiante: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}

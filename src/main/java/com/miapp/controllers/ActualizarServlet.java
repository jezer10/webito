package com.miapp.controllers;

import Entidades.Estudiante;
import Negocio.EstudianteService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;

@WebServlet(name = "ActualizarServlet", urlPatterns = {"/actualizar"})
public class ActualizarServlet extends HttpServlet {
    private EstudianteService service = new EstudianteService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int idEstudiante = Integer.parseInt(request.getParameter("id"));
            Estudiante estudiante = service.obtenerEstudiante(idEstudiante);
            
            if (estudiante == null) {
                request.setAttribute("error", "Estudiante no encontrado");
                request.getRequestDispatcher("error.jsp").forward(request, response);
            } else {
                request.setAttribute("estudiante", estudiante);
                request.getRequestDispatcher("WEB-INF/views/form.jsp").forward(request, response);
            }
        } catch (NumberFormatException | SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al obtener estudiante: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            int idEstudiante = Integer.parseInt(request.getParameter("id_estudiante"));
            String dni = request.getParameter("dni");
            String nombres = request.getParameter("nombres");
            String apellidos = request.getParameter("apellidos");
            String fechaNacimientoStr = request.getParameter("fecha_nacimiento");
            String sexo = request.getParameter("sexo");
            String direccion = request.getParameter("direccion");
            String telefono = request.getParameter("telefono");
            String correo = request.getParameter("correo");
            int idPais = Integer.parseInt(request.getParameter("id_pais"));
            String codigoEstudiante = request.getParameter("codigo_estudiante");

            LocalDate fechaNacimiento = LocalDate.parse(fechaNacimientoStr);

            service.actualizarEstudiante(idEstudiante, dni, nombres, apellidos, fechaNacimiento, 
                                        sexo, direccion, telefono, correo, idPais, codigoEstudiante);

            request.setAttribute("mensaje", "Estudiante actualizado correctamente");
            response.sendRedirect(request.getContextPath() + "/listar");
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Error de bases de datos: " + e.getMessage());
            request.getRequestDispatcher("WEB-INF/views/form.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al actualizar estudiante: " + e.getMessage());
            request.getRequestDispatcher("WEB-INF/views/form.jsp").forward(request, response);
        }
    }
}

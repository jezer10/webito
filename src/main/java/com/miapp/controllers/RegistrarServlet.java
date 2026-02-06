package com.miapp.controllers;

import Negocio.EstudianteService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;

@WebServlet(name = "RegistrarServlet", urlPatterns = {"/registar", "/register"})
public class RegistrarServlet extends HttpServlet {
    private EstudianteService service = new EstudianteService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("WEB-INF/views/form.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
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

            service.registrarEstudiante(dni, nombres, apellidos, fechaNacimiento, sexo, 
                                       direccion, telefono, correo, idPais, codigoEstudiante);

            request.setAttribute("mensaje", "Estudiante registrado correctamente");
            response.sendRedirect(request.getContextPath() + "/listar");
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Error de bases de datos: " + e.getMessage());
            request.getRequestDispatcher("WEB-INF/views/form.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error al registrar estudiante: " + e.getMessage());
            request.getRequestDispatcher("WEB-INF/views/form.jsp").forward(request, response);
        }
    }
}

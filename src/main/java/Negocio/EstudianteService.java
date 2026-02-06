package Negocio;

import Datos.EstudianteDAO;
import Entidades.Estudiante;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.List;

public class EstudianteService {
    private EstudianteDAO estudianteDAO = new EstudianteDAO();

    public void registrarEstudiante(String dni, String nombres, String apellidos, 
                                    LocalDate fechaNacimiento, String sexo, String direccion,
                                    String telefono, String correo, int idPais, String codigoEstudiante) throws SQLException {
        
        // Validaciones
        if (dni == null || dni.trim().isEmpty()) {
            throw new IllegalArgumentException("El DNI no puede estar vacío");
        }
        if (nombres == null || nombres.trim().isEmpty()) {
            throw new IllegalArgumentException("Los nombres no pueden estar vacíos");
        }
        if (apellidos == null || apellidos.trim().isEmpty()) {
            throw new IllegalArgumentException("Los apellidos no pueden estar vacíos");
        }
        if (codigoEstudiante == null || codigoEstudiante.trim().isEmpty()) {
            throw new IllegalArgumentException("El código de estudiante no puede estar vacío");
        }
        
        estudianteDAO.registrarEstudiante(dni, nombres, apellidos, fechaNacimiento, 
                                         sexo, direccion, telefono, correo, idPais, codigoEstudiante);
    }

    public List<Estudiante> listarEstudiantes() throws SQLException {
        return estudianteDAO.listarEstudiantes();
    }

    public Estudiante obtenerEstudiante(int idEstudiante) throws SQLException {
        return estudianteDAO.obtenerEstudiante(idEstudiante);
    }

    public void actualizarEstudiante(int idEstudiante, String dni, String nombres, String apellidos,
                                     LocalDate fechaNacimiento, String sexo, String direccion,
                                     String telefono, String correo, int idPais, String codigoEstudiante) throws SQLException {
        
        // Validaciones
        if (dni == null || dni.trim().isEmpty()) {
            throw new IllegalArgumentException("El DNI no puede estar vacío");
        }
        if (nombres == null || nombres.trim().isEmpty()) {
            throw new IllegalArgumentException("Los nombres no pueden estar vacíos");
        }
        if (apellidos == null || apellidos.trim().isEmpty()) {
            throw new IllegalArgumentException("Los apellidos no pueden estar vacíos");
        }
        
        estudianteDAO.actualizarEstudiante(idEstudiante, dni, nombres, apellidos, 
                                          fechaNacimiento, sexo, direccion, telefono, 
                                          correo, idPais, codigoEstudiante);
    }

    public void eliminarEstudiante(int idEstudiante) throws SQLException {
        if (idEstudiante <= 0) {
            throw new IllegalArgumentException("El ID del estudiante no es válido");
        }
        estudianteDAO.eliminarEstudiante(idEstudiante);
    }
}

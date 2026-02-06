package Entidades;

import java.time.LocalDate;

public class Estudiante {
    private int id_estudiante;
    private int id_persona;
    private int id_pais;
    private String codigo_estudiante;
    private String estado;
    
    // Datos de la persona
    private String dni;
    private String nombres;
    private String apellidos;
    private LocalDate fecha_nacimiento;
    private String sexo;
    private String direccion;
    private String telefono;
    private String correo;
    private String pais;

    public Estudiante() {
    }

    public Estudiante(int id_persona, int id_pais, String codigo_estudiante) {
        this.id_persona = id_persona;
        this.id_pais = id_pais;
        this.codigo_estudiante = codigo_estudiante;
        this.estado = "ACTIVO";
    }

    // Getters y Setters
    public int getIdEstudiante() {
        return id_estudiante;
    }

    public void setIdEstudiante(int id_estudiante) {
        this.id_estudiante = id_estudiante;
    }

    public int getIdPersona() {
        return id_persona;
    }

    public void setIdPersona(int id_persona) {
        this.id_persona = id_persona;
    }

    public int getIdPais() {
        return id_pais;
    }

    public void setIdPais(int id_pais) {
        this.id_pais = id_pais;
    }

    public String getCodigoEstudiante() {
        return codigo_estudiante;
    }

    public void setCodigoEstudiante(String codigo_estudiante) {
        this.codigo_estudiante = codigo_estudiante;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public String getDni() {
        return dni;
    }

    public void setDni(String dni) {
        this.dni = dni;
    }

    public String getNombres() {
        return nombres;
    }

    public void setNombres(String nombres) {
        this.nombres = nombres;
    }

    public String getApellidos() {
        return apellidos;
    }

    public void setApellidos(String apellidos) {
        this.apellidos = apellidos;
    }

    public LocalDate getFechaNacimiento() {
        return fecha_nacimiento;
    }

    public void setFechaNacimiento(LocalDate fecha_nacimiento) {
        this.fecha_nacimiento = fecha_nacimiento;
    }

    public String getSexo() {
        return sexo;
    }

    public void setSexo(String sexo) {
        this.sexo = sexo;
    }

    public String getDireccion() {
        return direccion;
    }

    public void setDireccion(String direccion) {
        this.direccion = direccion;
    }

    public String getTelefono() {
        return telefono;
    }

    public void setTelefono(String telefono) {
        this.telefono = telefono;
    }

    public String getCorreo() {
        return correo;
    }

    public void setCorreo(String correo) {
        this.correo = correo;
    }

    public String getPais() {
        return pais;
    }

    public void setPais(String pais) {
        this.pais = pais;
    }
}

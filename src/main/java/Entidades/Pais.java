package Entidades;

public class Pais {
    private int id_pais;
    private String nombre;
    private String prefijo;

    public Pais() {
    }

    public Pais(int id_pais, String nombre, String prefijo) {
        this.id_pais = id_pais;
        this.nombre = nombre;
        this.prefijo = prefijo;
    }

    public int getIdPais() {
        return id_pais;
    }

    public void setIdPais(int id_pais) {
        this.id_pais = id_pais;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getPrefijo() {
        return prefijo;
    }

    public void setPrefijo(String prefijo) {
        this.prefijo = prefijo;
    }
}

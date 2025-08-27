package model;

public class CentroSalud {
    private int idCentroSalud;
    private String nombre;
    private String direccion;
    private Double latitud;
    private Double longitud;

    // Constructores
    public CentroSalud() {}

    public CentroSalud(String nombre, String direccion, Double latitud, Double longitud) {
        this.nombre = nombre;
        this.direccion = direccion;
        this.latitud = latitud;
        this.longitud = longitud;
    }

    public CentroSalud(int idCentroSalud, String nombre, String direccion, Double latitud, Double longitud) {
        this.idCentroSalud = idCentroSalud;
        this.nombre = nombre;
        this.direccion = direccion;
        this.latitud = latitud;
        this.longitud = longitud;
    }

    // Getters y Setters
    public int getIdCentroSalud() {
        return idCentroSalud;
    }

    public void setIdCentroSalud(int idCentroSalud) {
        this.idCentroSalud = idCentroSalud;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getDireccion() {
        return direccion;
    }

    public void setDireccion(String direccion) {
        this.direccion = direccion;
    }

    public Double getLatitud() {
        return latitud;
    }

    public void setLatitud(Double latitud) {
        this.latitud = latitud;
    }

    public Double getLongitud() {
        return longitud;
    }

    public void setLongitud(Double longitud) {
        this.longitud = longitud;
    }

    public boolean tieneCoordenadasGPS() {
        return latitud != null && longitud != null;
    }

    public String getCoordenadas() {
        if (tieneCoordenadasGPS()) {
            return latitud + "," + longitud;
        }
        return "Sin coordenadas";
    }

    @Override
    public String toString() {
        return "CentroSalud{" +
                "idCentroSalud=" + idCentroSalud +
                ", nombre='" + nombre + '\'' +
                ", direccion='" + direccion + '\'' +
                ", latitud=" + latitud +
                ", longitud=" + longitud +
                '}';
    }

    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        CentroSalud that = (CentroSalud) obj;
        return idCentroSalud == that.idCentroSalud;
    }

    @Override
    public int hashCode() {
        return Integer.hashCode(idCentroSalud);
    }
}

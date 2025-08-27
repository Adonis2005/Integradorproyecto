package model;

import java.sql.Date;
import java.sql.Timestamp;

public class Nino {
    private int idNino;
    private String nombre;
    private String apellido;
    private String cedula;
    private Date fechaNacimiento;
    private String genero;
    private String lugarNacimiento;
    private int idRepresentante;
    private Timestamp fechaRegistro;

    // Campos adicionales para joins
    private String nombreRepresentante;
    private String apellidoRepresentante;
    private String telefonoRepresentante;

    // Constructores
    public Nino() {}

    public Nino(String nombre, String apellido, String cedula, Date fechaNacimiento,
                String genero, String lugarNacimiento, int idRepresentante) {
        this.nombre = nombre;
        this.apellido = apellido;
        this.cedula = cedula;
        this.fechaNacimiento = fechaNacimiento;
        this.genero = genero;
        this.lugarNacimiento = lugarNacimiento;
        this.idRepresentante = idRepresentante;
    }

    // Getters y Setters
    public int getIdNino() {
        return idNino;
    }

    public void setIdNino(int idNino) {
        this.idNino = idNino;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getApellido() {
        return apellido;
    }

    public void setApellido(String apellido) {
        this.apellido = apellido;
    }

    public String getCedula() {
        return cedula;
    }

    public void setCedula(String cedula) {
        this.cedula = cedula;
    }

    public Date getFechaNacimiento() {
        return fechaNacimiento;
    }

    public void setFechaNacimiento(Date fechaNacimiento) {
        this.fechaNacimiento = fechaNacimiento;
    }

    public String getGenero() {
        return genero;
    }

    public void setGenero(String genero) {
        this.genero = genero;
    }

    public String getLugarNacimiento() {
        return lugarNacimiento;
    }

    public void setLugarNacimiento(String lugarNacimiento) {
        this.lugarNacimiento = lugarNacimiento;
    }

    public int getIdRepresentante() {
        return idRepresentante;
    }

    public void setIdRepresentante(int idRepresentante) {
        this.idRepresentante = idRepresentante;
    }

    public Timestamp getFechaRegistro() {
        return fechaRegistro;
    }

    public void setFechaRegistro(Timestamp fechaRegistro) {
        this.fechaRegistro = fechaRegistro;
    }

    public String getNombreRepresentante() {
        return nombreRepresentante;
    }

    public void setNombreRepresentante(String nombreRepresentante) {
        this.nombreRepresentante = nombreRepresentante;
    }

    public String getApellidoRepresentante() {
        return apellidoRepresentante;
    }

    public void setApellidoRepresentante(String apellidoRepresentante) {
        this.apellidoRepresentante = apellidoRepresentante;
    }

    public String getTelefonoRepresentante() {
        return telefonoRepresentante;
    }

    public void setTelefonoRepresentante(String telefonoRepresentante) {
        this.telefonoRepresentante = telefonoRepresentante;
    }

    public String getNombreCompleto() {
        return nombre + " " + apellido;
    }

    public String getNombreCompletoRepresentante() {
        return nombreRepresentante + " " + apellidoRepresentante;
    }

    // Método para calcular edad en meses
    public int getEdadEnMeses() {
        if (fechaNacimiento == null) return 0;

        java.time.LocalDate fechaNac = fechaNacimiento.toLocalDate();
        java.time.LocalDate hoy = java.time.LocalDate.now();
        java.time.Period periodo = java.time.Period.between(fechaNac, hoy);

        return periodo.getYears() * 12 + periodo.getMonths();
    }

    // Método para calcular edad en años
    public int getEdadEnAnios() {
        if (fechaNacimiento == null) return 0;

        java.time.LocalDate fechaNac = fechaNacimiento.toLocalDate();
        java.time.LocalDate hoy = java.time.LocalDate.now();

        return java.time.Period.between(fechaNac, hoy).getYears();
    }

    @Override
    public String toString() {
        return "Nino{" +
                "idNino=" + idNino +
                ", nombre='" + nombre + '\'' +
                ", apellido='" + apellido + '\'' +
                ", cedula='" + cedula + '\'' +
                ", fechaNacimiento=" + fechaNacimiento +
                ", genero='" + genero + '\'' +
                ", idRepresentante=" + idRepresentante +
                '}';
    }

    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        Nino nino = (Nino) obj;
        return idNino == nino.idNino;
    }

    @Override
    public int hashCode() {
        return Integer.hashCode(idNino);
    }
}

package model;

import java.sql.Date;
import java.sql.Timestamp;

public class Alerta {
    private int idAlerta;
    private int idNino;
    private int idVacuna;
    private String tipoAlerta;
    private String mensaje;
    private Date fechaVencimiento;
    private String prioridad;
    private String estado;
    private Timestamp fechaCreacion;
    private Timestamp fechaActualizacion;

    // Campos adicionales para joins
    private String nombreNino;
    private String apellidoNino;
    private String cedulaNino;
    private String nombreVacuna;
    private String nombreRepresentante;
    private String apellidoRepresentante;
    private String telefonoRepresentante;
    private String correoRepresentante;

    // Constructores
    public Alerta() {
        this.estado = "ACTIVA";
    }

    public Alerta(int idNino, int idVacuna, String tipoAlerta, String mensaje,
                  Date fechaVencimiento, String prioridad) {
        this.idNino = idNino;
        this.idVacuna = idVacuna;
        this.tipoAlerta = tipoAlerta;
        this.mensaje = mensaje;
        this.fechaVencimiento = fechaVencimiento;
        this.prioridad = prioridad;
        this.estado = "ACTIVA";
    }

    // Getters y Setters
    public int getIdAlerta() {
        return idAlerta;
    }

    public void setIdAlerta(int idAlerta) {
        this.idAlerta = idAlerta;
    }

    public int getIdNino() {
        return idNino;
    }

    public void setIdNino(int idNino) {
        this.idNino = idNino;
    }

    public int getIdVacuna() {
        return idVacuna;
    }

    public void setIdVacuna(int idVacuna) {
        this.idVacuna = idVacuna;
    }

    public String getTipoAlerta() {
        return tipoAlerta;
    }

    public void setTipoAlerta(String tipoAlerta) {
        this.tipoAlerta = tipoAlerta;
    }

    public String getMensaje() {
        return mensaje;
    }

    public void setMensaje(String mensaje) {
        this.mensaje = mensaje;
    }

    public Date getFechaVencimiento() {
        return fechaVencimiento;
    }

    public void setFechaVencimiento(Date fechaVencimiento) {
        this.fechaVencimiento = fechaVencimiento;
    }

    public String getPrioridad() {
        return prioridad;
    }

    public void setPrioridad(String prioridad) {
        this.prioridad = prioridad;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public Timestamp getFechaCreacion() {
        return fechaCreacion;
    }

    public void setFechaCreacion(Timestamp fechaCreacion) {
        this.fechaCreacion = fechaCreacion;
    }

    public Timestamp getFechaActualizacion() {
        return fechaActualizacion;
    }

    public void setFechaActualizacion(Timestamp fechaActualizacion) {
        this.fechaActualizacion = fechaActualizacion;
    }

    public String getNombreNino() {
        return nombreNino;
    }

    public void setNombreNino(String nombreNino) {
        this.nombreNino = nombreNino;
    }

    public String getApellidoNino() {
        return apellidoNino;
    }

    public void setApellidoNino(String apellidoNino) {
        this.apellidoNino = apellidoNino;
    }

    public String getCedulaNino() {
        return cedulaNino;
    }

    public void setCedulaNino(String cedulaNino) {
        this.cedulaNino = cedulaNino;
    }

    public String getNombreVacuna() {
        return nombreVacuna;
    }

    public void setNombreVacuna(String nombreVacuna) {
        this.nombreVacuna = nombreVacuna;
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

    public String getCorreoRepresentante() {
        return correoRepresentante;
    }

    public void setCorreoRepresentante(String correoRepresentante) {
        this.correoRepresentante = correoRepresentante;
    }

    public String getNombreCompletoNino() {
        return nombreNino + " " + apellidoNino;
    }

    public String getNombreCompletoRepresentante() {
        return nombreRepresentante + " " + apellidoRepresentante;
    }

    // Método para verificar si la alerta está vencida
    public boolean isVencida() {
        if (fechaVencimiento == null) return false;
        return fechaVencimiento.before(new Date(System.currentTimeMillis()));
    }

    // Método para obtener días hasta vencimiento
    public long getDiasHastaVencimiento() {
        if (fechaVencimiento == null) return 0;
        long diff = fechaVencimiento.getTime() - System.currentTimeMillis();
        return diff / (24 * 60 * 60 * 1000);
    }

    // Método para obtener el color de la prioridad
    public String getColorPrioridad() {
        switch (prioridad.toUpperCase()) {
            case "CRÍTICA":
                return "danger";
            case "ALTA":
                return "warning";
            case "MEDIA":
                return "info";
            case "BAJA":
                return "secondary";
            default:
                return "primary";
        }
    }

    @Override
    public String toString() {
        return "Alerta{" +
                "idAlerta=" + idAlerta +
                ", idNino=" + idNino +
                ", idVacuna=" + idVacuna +
                ", tipoAlerta='" + tipoAlerta + '\'' +
                ", mensaje='" + mensaje + '\'' +
                ", fechaVencimiento=" + fechaVencimiento +
                ", prioridad='" + prioridad + '\'' +
                ", estado='" + estado + '\'' +
                '}';
    }

    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        Alerta alerta = (Alerta) obj;
        return idAlerta == alerta.idAlerta;
    }

    @Override
    public int hashCode() {
        return Integer.hashCode(idAlerta);
    }
}

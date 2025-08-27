package model;

import java.sql.Date;
import java.sql.Timestamp;

public class HistorialVacunacion {
    private int idHistorial;
    private int idNino;
    private int idVacuna;
    private Date fechaAplicacion;
    private String lote;
    private int dosis;
    private String observaciones;
    private int idMedico;
    private Timestamp fechaRegistro;

    // Campos adicionales para joins
    private String nombreNino;
    private String apellidoNino;
    private String cedulaNino;
    private String nombreVacuna;
    private String descripcionVacuna;
    private String nombreMedico;
    private String apellidoMedico;
    private int dosisTotalesVacuna;

    // Constructores
    public HistorialVacunacion() {}

    public HistorialVacunacion(int idNino, int idVacuna, Date fechaAplicacion,
                               String lote, int dosis, String observaciones, int idMedico) {
        this.idNino = idNino;
        this.idVacuna = idVacuna;
        this.fechaAplicacion = fechaAplicacion;
        this.lote = lote;
        this.dosis = dosis;
        this.observaciones = observaciones;
        this.idMedico = idMedico;
    }

    public HistorialVacunacion(int idNino, int idVacuna, Date fechaAplicacion,
                               int dosis, int idMedico, String observaciones) {
        this.idNino = idNino;
        this.idVacuna = idVacuna;
        this.fechaAplicacion = fechaAplicacion;
        this.dosis = dosis;
        this.idMedico = idMedico;
        this.observaciones = observaciones;
    }

    // Getters y Setters
    public int getIdHistorial() {
        return idHistorial;
    }

    public void setIdHistorial(int idHistorial) {
        this.idHistorial = idHistorial;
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

    public Date getFechaAplicacion() {
        return fechaAplicacion;
    }

    public void setFechaAplicacion(Date fechaAplicacion) {
        this.fechaAplicacion = fechaAplicacion;
    }

    public String getLote() {
        return lote;
    }

    public void setLote(String lote) {
        this.lote = lote;
    }

    public int getDosis() {
        return dosis;
    }

    public void setDosis(int dosis) {
        this.dosis = dosis;
    }

    public String getObservaciones() {
        return observaciones;
    }

    public void setObservaciones(String observaciones) {
        this.observaciones = observaciones;
    }

    public int getIdMedico() {
        return idMedico;
    }

    public void setIdMedico(int idMedico) {
        this.idMedico = idMedico;
    }

    public Timestamp getFechaRegistro() {
        return fechaRegistro;
    }

    public void setFechaRegistro(Timestamp fechaRegistro) {
        this.fechaRegistro = fechaRegistro;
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

    public String getDescripcionVacuna() {
        return descripcionVacuna;
    }

    public void setDescripcionVacuna(String descripcionVacuna) {
        this.descripcionVacuna = descripcionVacuna;
    }

    public String getNombreMedico() {
        return nombreMedico;
    }

    public void setNombreMedico(String nombreMedico) {
        this.nombreMedico = nombreMedico;
    }

    public String getApellidoMedico() {
        return apellidoMedico;
    }

    public void setApellidoMedico(String apellidoMedico) {
        this.apellidoMedico = apellidoMedico;
    }

    public int getDosisTotalesVacuna() {
        return dosisTotalesVacuna;
    }

    public void setDosisTotalesVacuna(int dosisTotalesVacuna) {
        this.dosisTotalesVacuna = dosisTotalesVacuna;
    }

    public String getNombreCompletoNino() {
        return nombreNino + " " + apellidoNino;
    }

    public String getNombreCompletoMedico() {
        return nombreMedico + " " + apellidoMedico;
    }

    // Método para verificar si el esquema está completo
    public boolean isEsquemaCompleto() {
        return dosis >= dosisTotalesVacuna;
    }

    // Método para obtener el porcentaje de completitud
    public double getPorcentajeCompletitud() {
        if (dosisTotalesVacuna == 0) return 100.0;
        return (double) dosis / dosisTotalesVacuna * 100.0;
    }

    @Override
    public String toString() {
        return "HistorialVacunacion{" +
                "idHistorial=" + idHistorial +
                ", idNino=" + idNino +
                ", idVacuna=" + idVacuna +
                ", fechaAplicacion=" + fechaAplicacion +
                ", lote='" + lote + '\'' +
                ", dosis=" + dosis +
                ", idMedico=" + idMedico +
                ", observaciones='" + observaciones + '\'' +
                '}';
    }

    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        HistorialVacunacion that = (HistorialVacunacion) obj;
        return idHistorial == that.idHistorial;
    }

    @Override
    public int hashCode() {
        return Integer.hashCode(idHistorial);
    }
}

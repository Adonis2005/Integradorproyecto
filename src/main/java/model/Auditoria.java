package model;

import java.sql.Timestamp;

public class Auditoria {
    private int idAuditoria;
    private int idUsuario;
    private String accion;
    private String tabla;
    private String registroId;
    private String valoresAnteriores;
    private String valoresNuevos;
    private String direccionIP;
    private String userAgent;
    private Timestamp fechaAccion;

    // Constructor vacío
    public Auditoria() {}

    // Constructor completo
    public Auditoria(int idUsuario, String accion, String tabla, String registroId,
                     String valoresAnteriores, String valoresNuevos, String direccionIP, String userAgent) {
        this.idUsuario = idUsuario;
        this.accion = accion;
        this.tabla = tabla;
        this.registroId = registroId;
        this.valoresAnteriores = valoresAnteriores;
        this.valoresNuevos = valoresNuevos;
        this.direccionIP = direccionIP;
        this.userAgent = userAgent;
    }

    // Getters y Setters
    public int getIdAuditoria() {
        return idAuditoria;
    }

    public void setIdAuditoria(int idAuditoria) {
        this.idAuditoria = idAuditoria;
    }

    public int getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
    }

    public String getAccion() {
        return accion;
    }

    public void setAccion(String accion) {
        this.accion = accion;
    }

    public String getTabla() {
        return tabla;
    }

    public void setTabla(String tabla) {
        this.tabla = tabla;
    }

    public String getRegistroId() {
        return registroId;
    }

    public void setRegistroId(String registroId) {
        this.registroId = registroId;
    }

    public String getValoresAnteriores() {
        return valoresAnteriores;
    }

    public void setValoresAnteriores(String valoresAnteriores) {
        this.valoresAnteriores = valoresAnteriores;
    }

    public String getValoresNuevos() {
        return valoresNuevos;
    }

    public void setValoresNuevos(String valoresNuevos) {
        this.valoresNuevos = valoresNuevos;
    }

    public String getDireccionIP() {
        return direccionIP;
    }

    public void setDireccionIP(String direccionIP) {
        this.direccionIP = direccionIP;
    }

    public String getUserAgent() {
        return userAgent;
    }

    public void setUserAgent(String userAgent) {
        this.userAgent = userAgent;
    }

    public Timestamp getFechaAccion() {
        return fechaAccion;
    }

    public void setFechaAccion(Timestamp fechaAccion) {
        this.fechaAccion = fechaAccion;
    }

    @Override
    public String toString() {
        return "Auditoria{" +
                "idAuditoria=" + idAuditoria +
                ", idUsuario=" + idUsuario +
                ", accion='" + accion + '\'' +
                ", tabla='" + tabla + '\'' +
                ", registroId='" + registroId + '\'' +
                ", fechaAccion=" + fechaAccion +
                '}';
    }
}

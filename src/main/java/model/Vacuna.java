package model;

public class Vacuna {
    private int idVacuna;
    private String nombre;
    private String descripcion;
    private int edadRecomendada; // en meses
    private int dosisTotales;
    private int intervaloDosis; // en días
    private boolean activa;

    // Constructores
    public Vacuna() {
        this.activa = true;
    }

    public Vacuna(String nombre, String descripcion, int edadRecomendada,
                  int dosisTotales, int intervaloDosis) {
        this.nombre = nombre;
        this.descripcion = descripcion;
        this.edadRecomendada = edadRecomendada;
        this.dosisTotales = dosisTotales;
        this.intervaloDosis = intervaloDosis;
        this.activa = true;
    }

    // Getters y Setters
    public int getIdVacuna() {
        return idVacuna;
    }

    public void setIdVacuna(int idVacuna) {
        this.idVacuna = idVacuna;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public int getEdadRecomendada() {
        return edadRecomendada;
    }

    public void setEdadRecomendada(int edadRecomendada) {
        this.edadRecomendada = edadRecomendada;
    }

    public int getDosisTotales() {
        return dosisTotales;
    }

    public void setDosisTotales(int dosisTotales) {
        this.dosisTotales = dosisTotales;
    }

    public int getIntervaloDosis() {
        return intervaloDosis;
    }

    public void setIntervaloDosis(int intervaloDosis) {
        this.intervaloDosis = intervaloDosis;
    }

    public boolean isActiva() {
        return activa;
    }

    public void setActiva(boolean activa) {
        this.activa = activa;
    }

    // Método para obtener la edad recomendada en formato legible
    public String getEdadRecomendadaTexto() {
        if (edadRecomendada == 0) {
            return "Al nacer";
        } else if (edadRecomendada < 12) {
            return edadRecomendada + " meses";
        } else {
            int años = edadRecomendada / 12;
            int meses = edadRecomendada % 12;
            if (meses == 0) {
                return años + " año" + (años > 1 ? "s" : "");
            } else {
                return años + " año" + (años > 1 ? "s" : "") + " y " + meses + " meses";
            }
        }
    }

    // Método para obtener el intervalo en formato legible
    public String getIntervaloDosisTexto() {
        if (intervaloDosis == 0) {
            return "Dosis única";
        } else if (intervaloDosis < 30) {
            return intervaloDosis + " días";
        } else {
            int meses = intervaloDosis / 30;
            return meses + " mes" + (meses > 1 ? "es" : "");
        }
    }

    @Override
    public String toString() {
        return "Vacuna{" +
                "idVacuna=" + idVacuna +
                ", nombre='" + nombre + '\'' +
                ", descripcion='" + descripcion + '\'' +
                ", edadRecomendada=" + edadRecomendada +
                ", dosisTotales=" + dosisTotales +
                ", intervaloDosis=" + intervaloDosis +
                ", activa=" + activa +
                '}';
    }

    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        Vacuna vacuna = (Vacuna) obj;
        return idVacuna == vacuna.idVacuna;
    }

    @Override
    public int hashCode() {
        return Integer.hashCode(idVacuna);
    }
}

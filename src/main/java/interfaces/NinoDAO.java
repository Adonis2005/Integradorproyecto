package interfaces;

import model.Nino;
import java.util.List;

public interface NinoDAO {

    /**
     * Registra un nuevo niño en el sistema
     * @param nino Objeto Nino con los datos a registrar
     * @return true si se registró exitosamente, false en caso contrario
     */
    boolean registrar(Nino nino);

    /**
     * Obtiene un niño por su ID
     * @param idNino ID del niño
     * @return Niño encontrado o null si no existe
     */
    Nino obtenerPorId(int idNino);

    /**
     * Obtiene un niño por su cédula
     * @param cedula Cédula del niño
     * @return Niño encontrado o null si no existe
     */
    Nino obtenerPorCedula(String cedula);

    /**
     * Obtiene todos los niños de un representante
     * @param idRepresentante ID del representante
     * @return Lista de niños del representante
     */
    List<Nino> obtenerPorRepresentante(int idRepresentante);

    /**
     * Obtiene todos los niños del sistema
     * @return Lista de todos los niños
     */
    List<Nino> obtenerTodos();

    /**
     * Obtiene niños por rango de edad
     * @param edadMinima Edad mínima en meses
     * @param edadMaxima Edad máxima en meses
     * @return Lista de niños en el rango de edad
     */
    List<Nino> obtenerPorRangoEdad(int edadMinima, int edadMaxima);

    /**
     * Obtiene niños por género
     * @param genero Género (M/F)
     * @return Lista de niños del género especificado
     */
    List<Nino> obtenerPorGenero(String genero);

    /**
     * Actualiza los datos de un niño
     * @param nino Niño con los datos actualizados
     * @return true si se actualizó exitosamente, false en caso contrario
     */
    boolean actualizar(Nino nino);

    /**
     * Elimina un niño del sistema
     * @param idNino ID del niño a eliminar
     * @return true si se eliminó exitosamente, false en caso contrario
     */
    boolean eliminar(int idNino);

    /**
     * Verifica si existe un niño con la cédula especificada
     * @param cedula Cédula a verificar
     * @return true si existe, false en caso contrario
     */
    boolean existeCedula(String cedula);

    /**
     * Busca niños por criterio
     * @param criterio Criterio de búsqueda (nombre, apellido, cedula)
     * @param valor Valor a buscar
     * @return Lista de niños que coinciden con el criterio
     */
    List<Nino> buscar(String criterio, String valor);

    /**
     * Obtiene el conteo total de niños
     * @return Número total de niños registrados
     */
    int contarTotal();

    /**
     * Obtiene el conteo de niños por género
     * @param genero Género (M/F)
     * @return Número de niños del género especificado
     */
    int contarPorGenero(String genero);

    /**
     * Obtiene niños que requieren vacunas según su edad
     * @param idVacuna ID de la vacuna
     * @return Lista de niños elegibles para la vacuna
     */
    List<Nino> obtenerElegiblesParaVacuna(int idVacuna);
}

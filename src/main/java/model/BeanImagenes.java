package model;

public class BeanImagenes {
    private int id_imagen;
    private int id_producto;
    private String imagen;

    public BeanImagenes() {
    }

    public BeanImagenes(int id_imagen, int id_producto, String imagen) {
        this.id_imagen = id_imagen;
        this.id_producto = id_producto;
        this.imagen = imagen;
    }

    public int getId_imagen() {
        return id_imagen;
    }

    public void setId_imagen(int id_imagen) {
        this.id_imagen = id_imagen;
    }

    public int getId_producto() {
        return id_producto;
    }

    public void setId_producto(int id_producto) {
        this.id_producto = id_producto;
    }

    public String getImagen() {
        return imagen;
    }

    public void setImagen(String imagen) {
        this.imagen = imagen;
    }
}

package model;

import java.nio.file.Path;
import java.util.stream.Stream;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Base64;
import java.util.List;

import org.springframework.core.io.Resource;
import org.springframework.web.multipart.MultipartFile;

public class DAOProductos {
    PreparedStatement ps;
    ResultSet rs;
    Connection con;
    Conexion cn = new Conexion();

    public List listar() {
        List<BeanProductos> lista = new ArrayList<>();
        String sql = "SELECT * FROM CONSULTA_PRODUCTOS";

        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                BeanProductos ba = new BeanProductos();
                ba.setId(rs.getInt(1));
                ba.setId_oferta(rs.getInt(2));
                ba.setId_categoria(rs.getInt(3));
                ba.setEstado_categoria(rs.getBoolean(4));
                ba.setTitulo(rs.getString(5));
                ba.setDescripcionProducto(rs.getString(6));
                ba.setMasInfo(rs.getString(7));
                ba.setPrecioMin(rs.getDouble(8));
                ba.setPrecioMax(rs.getDouble(9));
                ba.setEstado(rs.getBoolean(10));
                ba.setStock(rs.getInt(11));
                ba.setCategoria(rs.getString(12));
                lista.add(ba);
            }
        } catch (Exception e) {
            // TODO: handle exception
        }
        return lista;
    }
    public List listarOffertas() {
        List<BeanProductos> lista = new ArrayList<>();
        String sql = "SELECT * FROM CONSULTA_PRODUCTOS_OFERTAS";

        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                BeanProductos ba = new BeanProductos();
                ba.setId(rs.getInt(1));
                ba.setId_oferta(rs.getInt(2));
                ba.setId_categoria(rs.getInt(3));
                ba.setEstado_categoria(rs.getBoolean(4));
                ba.setTitulo(rs.getString(5));
                ba.setDescripcionProducto(rs.getString(6));
                ba.setMasInfo(rs.getString(7));
                ba.setPrecioMin(rs.getDouble(8));
                ba.setPrecioMax(rs.getDouble(9));
                ba.setEstado(rs.getBoolean(10));
                ba.setStock(rs.getInt(11));
                ba.setCategoria(rs.getString(12));
                ba.setEstado_oferta(rs.getBoolean(13));
                lista.add(ba);
            }
        } catch (Exception e) {
            // TODO: handle exception
        }
        return lista;
    }

    public int visibilidad(BeanProductos bean) {
        int r = 0;
        String sql = "UPDATE PRODUCTOS SET ESTADO = ? WHERE ID_PRODUCTO = ?";
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setBoolean(1, bean.getEstado());
            ps.setInt(2, bean.getId());
            r = ps.executeUpdate();
            if (r == 1) {
                r = 1;
            } else {
                r = 0;
            }
        } catch (Exception e) {

        }
        return r;
    }

    public BeanProductos listarId(int id) {
        BeanProductos bean = new BeanProductos();
        String sql = "SELECT ID_PRODUCTO, TITULO_PRODUCTO, DESCRIPCION_PRODUCTO, INFO_PRODUCTO, PRECIO_MIN, " +
                "PRECIO_MAX, ESTADO, STOCK, ID_CATEGORIA FROM PRODUCTOS WHERE ID_PRODUCTO = " + id;
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                bean.setId(rs.getInt(1));
                bean.setTitulo(rs.getString(2));
                bean.setDescripcionProducto(rs.getString(3));
                bean.setMasInfo(rs.getString(4));
                bean.setPrecioMin(rs.getDouble(5));
                bean.setPrecioMax(rs.getDouble(6));
                bean.setEstado(rs.getBoolean(7));
                bean.setStock(rs.getInt(8));
                bean.setId_categoria(rs.getInt(9));
            }
        } catch (Exception e) {

        }
        return bean;
    }

    // agregar
    public void agregar(BeanProductos bp) {
        String sql = "INSERT INTO productos(TITULO_PRODUCTO,DESCRIPCION_PRODUCTO,INFO_PRODUCTO,PRECIO_MIN,PRECIO_MAX,ESTADO,STOCK,ID_CATEGORIA)values (?,?,?,?,?,?,?,?)";

        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);

            ps.setString(1, bp.getTitulo());
            ps.setString(2, bp.getDescripcionProducto());
            ps.setString(3, bp.getMasInfo());
            ps.setDouble(4, bp.getPrecioMin());
            ps.setDouble(5, bp.getPrecioMax());
            ps.setBoolean(6, bp.getEstado());
            ps.setInt(7, bp.getStock());
            ps.setInt(8, bp.getId_categoria());
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    public int actualizar(BeanProductos bean) {
        int r = 0;
        String sql = "UPDATE PRODUCTOS SET TITULO_PRODUCTO = ?, DESCRIPCION_PRODUCTO = ?, INFO_PRODUCTO = ?," +
                "PRECIO_MIN = ?, PRECIO_MAX = ?, ESTADO = ?, STOCK = ? " +
                "WHERE ID_PRODUCTO = ?";
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setString(1, bean.getTitulo());
            ps.setString(2, bean.getDescripcionProducto());
            ps.setString(3, bean.getMasInfo());
            ps.setDouble(4, bean.getPrecioMin());
            ps.setDouble(5, bean.getPrecioMax());
            ps.setBoolean(6, bean.getEstado());
            ps.setInt(7, bean.getStock());
            ps.setInt(8, bean.getId());
            r = ps.executeUpdate();
            if (r == 1) {
                r = 1;
            } else {
                r = 0;
            }
        } catch (Exception e) {
        }
        return r;
    }

    public BeanProductos buscar(int id) {
        BeanProductos bean = new BeanProductos();
        String sql = "SELECT PRODUCTOS.ID_PRODUCTO,PRODUCTOS.TITULO_PRODUCTO,PRODUCTOS.DESCRIPCION_PRODUCTO,PRODUCTOS.INFO_PRODUCTO,PRODUCTOS.PRECIO_MIN,PRODUCTOS.PRECIO_MAX,PRODUCTOS.ESTADO,PRODUCTOS.STOCK,PRODUCTOS.ID_OFERTA,PRODUCTOS.ID_CATEGORIA,CATEGORIAS.ESTADO FROM PRODUCTOS, CATEGORIAS WHERE PRODUCTOS.ID_CATEGORIA = CATEGORIAS.ID_CATEGORIA AND PRODUCTOS.ID_PRODUCTO = "
                + id;
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery(sql);
            while (rs.next()) {
                bean.setId(rs.getInt(1));
                bean.setTitulo(rs.getString(2));
                bean.setDescripcionProducto(rs.getString(3));
                bean.setMasInfo(rs.getString(4));
                bean.setPrecioMin(rs.getDouble(5));
                bean.setPrecioMax(rs.getDouble(6));
                bean.setEstado(rs.getBoolean(7));
                bean.setStock(rs.getInt(8));
                bean.setId_oferta(rs.getInt(9));
                bean.setId_categoria(rs.getInt(10));
                bean.setEstado_categoria(rs.getBoolean(11));

                System.out.println("si envie todo");

            }
        } catch (Exception sqlException) {
        }
        return bean;
    }

    public List listarPorCategoria(String cate) {
        List<BeanProductos> lista = new ArrayList<>();

        String sql = "SELECT * FROM CONSULTA_PRODUCTOS WHERE CATEGORIA = ?";

        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setString(1, cate);
            rs = ps.executeQuery();
            while (rs.next()) {
                BeanProductos ba = new BeanProductos();
                ba.setId(rs.getInt(1));
                ba.setId_oferta(rs.getInt(2));
                ba.setId_categoria(rs.getInt(3));
                ba.setEstado_categoria(rs.getBoolean(4));
                ba.setTitulo(rs.getString(5));
                ba.setDescripcionProducto(rs.getString(6));
                ba.setMasInfo(rs.getString(7));
                ba.setPrecioMin(rs.getDouble(8));
                ba.setPrecioMax(rs.getDouble(9));
                ba.setEstado(rs.getBoolean(10));
                ba.setStock(rs.getInt(11));
                ba.setCategoria(rs.getString(12));
                lista.add(ba);
            }
        } catch (Exception e) {
            // TODO: handle exception
        }

        return lista;
    }

    public int consultarId(String titulo, String desc) {
        int id = 0;
        String sql = "SELECT ID_PRODUCTO FROM PRODUCTOS WHERE TITULO_PRODUCTO = ? AND DESCRIPCION_PRODUCTO = ?";

        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setString(1, titulo);
            ps.setString(2, desc);
            rs = ps.executeQuery();
            while (rs.next()) {
                id = rs.getInt(1);
            }
        } catch (Exception e) {
        }

        return id;
    }

    public void agregarImages(int id, String ruta) {
        String sql = "INSERT INTO IMAGENES (ID_PRODUCTO, IMAGEN) VALUES (?, ?)";

        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            ps.setString(2, ruta);
            ps.executeUpdate();
        } catch (Exception e) {
        }
    }

    public List buscarImagenes() {

        List<BeanImagenes> lista = new ArrayList<>();

        String sql = "SELECT * FROM IMAGENES";

        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                BeanImagenes bi = new BeanImagenes();
                bi.setId_imagen(rs.getInt(1));
                bi.setId_producto(rs.getInt(3));
                bi.setImagen(rs.getString(2));
                lista.add(bi);
            }
        } catch (Exception e) {
        }

        return lista;

    }

    public List buscarImagenesId(int id) {

        List<BeanImagenes> lista = new ArrayList<>();

        String sql = "SELECT * FROM IMAGENES WHERE ID_PRODUCTO = ?";

        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            while (rs.next()) {
                BeanImagenes bi = new BeanImagenes();
                bi.setId_imagen(rs.getInt(1));
                bi.setId_producto(rs.getInt(3));
                bi.setImagen(rs.getString(2));
                lista.add(bi);
            }
        } catch (Exception e) {
        }

        return lista;

    }

    public void actualizarOferta(int id_oferta, int id_producto) {
        String sql = "UPDATE PRODUCTOS SET ID_OFERTA = ? WHERE ID_PRODUCTO = ?";
        System.out.println("\nid oferta dao: " + id_oferta);
        System.out.println("\nid producto dao: " + id_producto);
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            ps.setInt(1, id_oferta);
            ps.setInt(2, id_producto);
            ps.executeUpdate();
        } catch (Exception e) {
        }
    }

   
    public List busqueda(String busqueda) {
        List<BeanProductos> lista = new ArrayList<>();
        String sql = "SELECT * FROM CONSULTA_PRODUCTOS WHERE TITULO LIKE '%" + busqueda + "%' || DESCRIPCION LIKE '%" + busqueda + "%' || CATEGORIA LIKE '%" + busqueda + "%'";
        try {
            con = cn.getConnection();
            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();
            while (rs.next()) {
                BeanProductos ba = new BeanProductos();
                ba.setId(rs.getInt(1));
                ba.setId_oferta(rs.getInt(2));
                ba.setId_categoria(rs.getInt(3));
                ba.setEstado_categoria(rs.getBoolean(4));
                ba.setTitulo(rs.getString(5));
                ba.setDescripcionProducto(rs.getString(6));
                ba.setMasInfo(rs.getString(7));
                ba.setPrecioMin(rs.getDouble(8));
                ba.setPrecioMax(rs.getDouble(9));
                ba.setEstado(rs.getBoolean(10));
                ba.setStock(rs.getInt(11));
                ba.setCategoria(rs.getString(12));
                lista.add(ba);
            }
        } catch (Exception e) {

        }
        for (BeanProductos beanProductos : lista) {
            System.out.println(beanProductos.getCategoria());
            System.out.println(beanProductos.getDescripcionProducto());
            System.out.println(beanProductos.getEstado());
        }
        return lista;
    }

}

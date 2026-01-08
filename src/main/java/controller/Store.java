package controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import model.BeanCategorias;
import model.BeanImagenes;
import model.BeanOfertas;
import model.BeanProductos;
import model.DAOCategorias;
import model.DAOProductos;
import model.DAOfertas;

@MultipartConfig
@WebServlet(name = "Store", urlPatterns = { "/Store" })
public class Store extends HttpServlet {
    DAOCategorias dao = new DAOCategorias();
    DAOProductos daoProductos = new DAOProductos();
    DAOfertas daoOfertas = new DAOfertas();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        if (accion == null) {
            accion = "inicio";
        }

        switch (accion) {
            case "inicio":
                List<BeanCategorias> listaCategorias = dao.listar();
                request.setAttribute("listado", listaCategorias);

                List<BeanProductos> listaProductos = daoProductos.listar();
                request.setAttribute("lista", listaProductos);

                List<BeanProductos> lst = daoProductos.listarOffertas();
                request.setAttribute("listadosp", lst);

                List<BeanOfertas> listaOferta = daoOfertas.listarTienda();
                request.setAttribute("ListaOffer", listaOferta);

                List<BeanImagenes> listaImagenes = daoProductos.buscarImagenes();
                request.setAttribute("img", listaImagenes);

                request.getRequestDispatcher("store/index.jsp").forward(request, response);
                break;

            case "ofertas":
                List<BeanCategorias> listaCategoriasOfertas = dao.listar();
                request.setAttribute("listado", listaCategoriasOfertas);

                List<BeanProductos> listaProductos1 = daoProductos.listar();
                request.setAttribute("lista", listaProductos1);

                List<BeanOfertas> listaOferta1 = daoOfertas.listarTienda();
                request.setAttribute("ListaOffer", listaOferta1);

                List<BeanImagenes> listaImagens = daoProductos.buscarImagenes();
                request.setAttribute("img", listaImagens);

                request.getRequestDispatcher("store/indexOfertas.jsp").forward(request, response);
                break;

            case "categoria":
                List<BeanCategorias> l = dao.listar();
                request.setAttribute("listado", l);

                List<BeanOfertas> listaOf = daoOfertas.listarTienda();
                request.setAttribute("ListaOffer", listaOf);

                List<BeanProductos> ls = daoProductos.listarPorCategoria(request.getParameter("cate"));
                request.setAttribute("lista", ls);

                List<BeanImagenes> listaImage = daoProductos.buscarImagenes();
                request.setAttribute("img", listaImage);

                System.out.println(request.getParameter("cate"));
                request.getRequestDispatcher("store/indexCategorias.jsp").forward(request, response);
                break;

            case "producto":

                int id = Integer.parseInt(request.getParameter("id"));
                BeanProductos BeanProducto = daoProductos.buscar(id);
                request.setAttribute("BeanProducto", BeanProducto);

                List<BeanCategorias> ls1 = dao.listar();
                request.setAttribute("listado", ls1);

                List<BeanProductos> listaProducts = daoProductos.listar();
                request.setAttribute("listaProducts", listaProducts);

                BeanOfertas bOfer = daoOfertas.buscar(BeanProducto.getId());
                request.setAttribute("bOfer", bOfer);

                List<BeanImagenes> listaImagenes1 = daoProductos.buscarImagenesId(id);
                request.setAttribute("img", listaImagenes1);

                request.getRequestDispatcher("store/producto.jsp").forward(request, response);

                break;

            case "buscar":

                String busqueda = request.getParameter("busqueda");
                List<BeanProductos> bean = daoProductos.busqueda(busqueda);
                request.setAttribute("lista", bean);
                
                List<BeanOfertas> li1staOf = daoOfertas.listarTienda();
                request.setAttribute("ListaOffer", li1staOf);

                List<BeanImagenes> listaIage = daoProductos.buscarImagenes();
                request.setAttribute("img", listaIage);

                List<BeanCategorias> lse = dao.listar();
                request.setAttribute("listado", lse);
                request.getRequestDispatcher("store/resultados.jsp").forward(request, response);
                break;

            default:
                request.getRequestDispatcher("Store?accion=inicio").forward(request, response);
                break;
        }

    }

}

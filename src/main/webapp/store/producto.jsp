<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
        <%@ page contentType="text/html;charset=UTF-8" language="java" %>
            <html lang="en">

            <head>
                <%@ include file="views/head.jsp" %>
                    <title>Producto</title>
            </head>
            <style>
                #contenedor {
                    margin-bottom: 30px;
                }

                #contenedor-img {
                    margin: 0 auto;
                    margin-top: 5vh;
                    text-align: center;
                    background-color: white;
                }

                .informacion {
                    margin: 0 auto;
                }

                #titulo {
                    padding-bottom: 40px;
                    font-size: 2.8em;
                    padding-top: 7vh;
                    text-align: center;
                }

                #disponibilidad {
                    padding-top: 1vh;
                    padding-left: 7vh;
                    color: green;
                }

                .desc {
                    padding-left: 7vh;
                    padding-top: 4vh;
                }

                #desc_c {
                    padding-left: 3vh;
                    padding-right: 2vh !important;
                }

                #precio {
                    font-size: 3em;
                    padding-left: 7vh;
                    margin-bottom: 0;
                }

                select {
                    border-radius: 4px;
                }

                label {
                    font-size: 1.5em;
                }

                #desc-larga {
                    margin-top: 15px;
                    padding: 30px;
                    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                    text-align: justify;
                }

                #detalles {
                    width: 50%;
                    padding-right: 2vh !important;
                }

                #color,
                #talla {
                    width: 80%;
                }
            </style>

            <body>
                <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"
                    integrity="sha512-894YE6QWD5I59HgZOGReFYm4dnWc1Qt5NtvYSaNcOP+u1T9qYdvdihz0PPSiiqn/+/3e7Jo4EaG7TubfWGUrMQ=="
                    crossorigin="anonymous" referrerpolicy="no-referrer"></script>
                <script>
                    window.addEventListener("load", function (event) {
                        $(".mas-info").append(`${BeanProducto.getMasInfo()}`);
                        $(".desc1").append(`${BeanProducto.getDescripcionProducto()}`);
                    });
                </script>
                <%@ include file="views/header.jsp" %>
                    <div class="container-fluid" id="contenedor">
                        <div class="row">
                            <style>
                                .container-fluid {
                                    height: 100%;
                                    width: 100%;
                                }

                                .carousel-inner img {
                                    height: 270px;
                                }

                                #carouselExampleDark {
                                    box-shadow: 10px 10px 5px 0px rgba(0, 0, 0, 0.2);
                                }
                            </style>
                            <div id="carouselExampleDark" class="carousel carousel-dark slide carousel-fade m-5"
                                data-ride="carousel" style="width: 500px;">
                                <div class="carousel-indicators">
                                    <c:forEach var="img" items="${img}" varStatus="status">
                                        <c:if test="${status.count > 1}">
                                            <button type="button" data-bs-target="#carouselExampleDark"
                                                data-bs-slide-to="${status.count-1}"></button>
                                        </c:if>
                                        <c:if test="${status.count == 1}">
                                            <button type="button" data-bs-target="#carouselExampleDark"
                                                data-bs-slide-to="${status.count-1}" class="active"></button>
                                        </c:if>
                                    </c:forEach>
                                    <!-- 
                                      <button type="button" data-bs-target="#carouselExampleDark" data-bs-slide-to="0" class="active"></button>
                                      <button type="button" data-bs-target="#carouselExampleDark" data-bs-slide-to="1"></button>
                                      <button type="button" data-bs-target="#carouselExampleDark" data-bs-slide-to="2"></button> -->
                                </div>
                                <div class="carousel-inner" style="width: 100%;">
                                    <c:forEach var="img" items="${img}" varStatus="status">
                                        <c:if test="${status.count == 1}">
                                            <div class="carousel-item active">
                                                <!-- Cambiar -->
                                                <img src="${img.getImagen()}" alt="Image" width="100%">
                                            </div>
                                        </c:if>
                                        <c:if test="${status.count > 1}">
                                            <div class="carousel-item">
                                                <img src="${img.getImagen()}" alt="Image" width="100%">
                                            </div>
                                        </c:if>
                                    </c:forEach>
                                </div>
                                <a class="carousel-control-prev" href="#carouselExampleDark" data-slide="prev">
                                    <span class="carousel-control-prev-icon"></span>
                                </a>
                                <a class="carousel-control-next" href="#carouselExampleDark" data-slide="next">
                                    <span class="carousel-control-next-icon"></span>
                                </a>
                            </div>
                            <script>
                                $(document).ready(function () {
                                    $(".carousel").carousel({
                                        interval: 5000,
                                    });
                                });
                            </script>
                            <div class="col-md-6 col-lg-6 p-0" style="margin-top: 5vh;">
                                <div class="informacion">
                                    <h1 class="mt-3" id="titulo">
                                        <c:out value="${BeanProducto.getTitulo()}"></c:out>
                                    </h1>
                                    <h3 id="disponibilidad">
                                        <c:if test="${BeanProducto.getEstado() && BeanProducto.getEstado_categoria()}">
                                            Disponible
                                        </c:if>
                                        <c:if
                                            test="${!BeanProducto.getEstado() || !BeanProducto.getEstado_categoria()}">
                                            No Disponible
                                        </c:if>
                                    </h3>
                                    <div class="desc">
                                        <h5 id="desc_c_titulo"><b> Descripci&oacute;n: </b></h5>
                                        <div class="desc1"></div>
                                    </div>
                                    <div class="container">
                                        <div class="row">
                                            <div class="col-md-6 col-lg-6 p-0" id="detalles">
                                                <h1 id="precio">$<c:out value="${BeanProducto.getPrecioMin()}">
                                                    </c:out>
                                                    <c:if test="${BeanProducto.getPrecioMax() > 0}"> - $
                                                        <c:out value="${BeanProducto.getPrecioMax()}">
                                                        </c:out>
                                                    </c:if>
                                                </h1>
                                            </div>
                                        </div>
                                        <c:if test="${BeanProducto.getId_oferta() == bOfer.getId()}">
                                            <c:if test="${bOfer.getEstado()}">
                                                <div class="row mt-3">
                                                    <div class="col-md-6 col-lg-6 p-0" id="detalles">
                                                        <h1>
                                                            <c:out value="${bOfer.getTitulo()}"></c:out>:
                                                        </h1>
                                                        <div class="descOffer">
                                                            <c:out value="${bOfer.getDescripcion()}"></c:out>
                                                        </div>
                                                    </div>
                                                </div>
                                            </c:if>
                                        </c:if>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="container-fluid" id="desc-larga">
                        <h3>Mas informaci&oacute;n:</h3>
                        <div class="mas-info">
                        </div>
                    </div>
            </body>

            </html>
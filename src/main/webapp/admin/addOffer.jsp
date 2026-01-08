<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
        <%@ page contentType="text/html;charset=UTF-8" language="java" %>
            <html lang="en">

            <head>
                <%@ include file="views/head.jsp" %>
                    <link rel="stylesheet" type="text/css"
                        href="https://cdn.datatables.net/1.12.1/css/jquery.dataTables.css">
                    <script type="text/javascript" charset="utf8"
                        src="https://cdn.datatables.net/1.12.1/js/jquery.dataTables.js"></script>
            </head>

            <% session=request.getSession(); String usuarioSession=(String) session.getAttribute("usuario"); if
                (usuarioSession==null) { request.getRequestDispatcher("noSession.jsp").forward(request, response); }
                else{ %>

                <body>
                    <style>
                        table {
                            width: 100%;
                            margin: 0 auto;
                            margin-top: 25px;
                            text-align: center;
                        }

                        thead {
                            margin-top: 25px;
                        }

                        label {
                            margin-top: 25px;
                            margin-bottom: 25px;
                        }

                        table th {
                            margin-top: 25px;
                            border: 2px solid black;
                            padding: 10px;
                        }


                        .encabezado {
                            font-weight: bold;
                            font-size: 18px;
                            background-color: rgb(12, 177, 143);
                        }

                        .btn-success,
                        .btn-warning,
                        .btn-info {
                            width: 150px;
                            margin-left: 10px;
                        }

                        .btn-group {
                            margin-left: auto;
                            margin-right: auto;
                        }
                    </style>

                    <%@ include file="views/headerAdmin.jsp" %>

                        <style>
                            /* Estilos del Formulario */

                            * {
                                padding: 0;
                                margin: 0;
                                box-sizing: border-box;
                            }

                            .titulo-form {
                                text-align: center;
                                background-color: #191970 !important;
                                color: #ffffff;
                            }

                            #logo {
                                width: 15%;
                            }

                            .contenedor {
                                background-color: #f5f8ff;
                                border: 1px solid #191970;
                                width: 70%;
                                min-width: 290px;
                                position: relative;
                                margin: 50px auto;
                                padding: 50px 20px;
                                border-radius: 7px;
                                box-shadow: 0 20px 35px rgba(0, 0, 0, 0.05);
                            }

                            .photo-calendar {
                                display: grid;
                                grid-template-columns: 50% 50%;
                                justify-content: space-between;
                            }


                            .photo {
                                width: 90%;
                                text-align: center;

                            }

                            .group {
                                margin-top: 2%;
                            }

                            .photo-calendar {
                                margin-top: 2%;
                            }

                            /* Estilo Botones */

                            .formButtons {
                                margin-top: 2%;
                                margin-left: auto;
                                margin-right: auto;
                                text-align: center;
                                width: 70%;
                            }

                            /******************************* input type file ********************************/
                            .image_container {
                                margin-top: 15px;
                                margin-left: 10px;
                                margin-right: 10px;
                                margin-bottom: 15px;
                                height: 120px;
                                width: 200px;
                                overflow: hidden;
                            }

                            .image_container img {
                                height: 100%;
                                width: auto;
                                object-fit: cover;
                            }

                            .image_container span {
                                top: -6px;
                                right: 15px;
                                color: red;
                                font-size: 28px;
                                font-weight: normal;
                                cursor: pointer;
                            }

                            #img-upload {
                                margin-bottom: 25px;
                                margin-right: 10px;
                            }

                            /***************radio buttons*************/

                            .checks {
                                height: 60px;
                                width: 100%;
                                position: relative;
                                margin: auto;
                                top: 0;
                                bottom: 0;
                                left: 0;
                                right: 0;
                                display: flex;
                                align-items: center;
                            }

                            .check-label {
                                color: #4c4c4c;
                                font-size: 16px;
                                font-weight: 600;
                                cursor: pointer;
                                margin-left: 15px;
                            }
                        </style>

                        <div class="contenedor titulo-form">
                            <h1>Aplicar Ofertas</h1>
                        </div>
                        <div class="contenedor">

                            <form action="ServletProductos" method="post" name="formOffer" id="form">
                                <input type="hidden" name="id" value="${id}">
                                <script style="visibility: visible;">
                                    $(document).ready(function () {
                                        $('#productos').DataTable();
                                    });
                                </script>
                                <div class="table-responsive">
                                    <table id="productos" class="display">
                                        <thead>
                                            <tr>
                                                <th class="encabezado">#</th>
                                                <th class="encabezado">Producto</th>
                                                <th class="encabezado">Descripci&oacute;n</th>
                                                <th class="encabezado" style="width: 50px!important;">Seleccionar</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <c:forEach var="lista" items="${lista}" varStatus="status">
                                                <c:if
                                                    test="${lista.getId_oferta() == 0 || lista.getId_oferta() == null}">
                                                    <tr>
                                                        <td>
                                                            <c:out value="${status.count}"></c:out>
                                                        </td>
                                                        <td>
                                                            <c:out value="${lista.getTitulo()}"></c:out>
                                                        </td>
                                                        <td>
                                                            ${lista.getDescripcionProducto()}
                                                        </td>
                                                        <td>
                                                            <div class="mt-0"
                                                                style="margin: 0 auto;padding-bottom: 15px;">
                                                                <input class="form-check-input mt-0" size="100"
                                                                    name="producto" value="${lista.getId()}"
                                                                    type="checkbox">
                                                            </div>
                                                        </td>
                                                    </tr>
                                                </c:if>
                                            </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                                <div class="formButtons">
                                    <input type="hidden" name="accion" value="actualizar-oferta">
                                    <button type="button" class="btn btn-success btn-lg"
                                        onclick="showAlertOferta()">Guardar</button>
                                    <button type="button" class="btn btn-danger btn-lg" onclick="showAlert()">Salir Sin
                                        Guardar</button>
                                </div>
                            </form>
                        </div>
                        <script>
                            var images = [];

                            function image_select() {
                                var image = document.getElementById('image').files;
                                for (i = 0; i < image.length; i++) {
                                    if (check_duplicate(image[i].name)) {
                                        images.push({
                                            "name": image[i].name,
                                            "url": URL.createObjectURL(image[i]),
                                            "file": image[i],
                                        })
                                    } else {
                                        alert(image[i].name + " ya fue agregada");
                                    }
                                }
                                document.getElementById('form').reset();
                                document.getElementById('container').innerHTML = image_show();
                            }

                            function image_show() {
                                var image = "";
                                images.forEach((i) => {
                                    image += `<div class="image_container d-flex justify-content-center position-relative">
                  <img src="`+ i.url + `" alt="Image">
                  <span class="position-absolute" onclick="delete_image(`+ images.indexOf(i) + `)">&times;</span>
              </div>`;
                                })
                                return image;
                            }

                            function delete_image(e) {
                                images.splice(e, 1);
                                document.getElementById('container').innerHTML = image_show();
                            }

                            function check_duplicate(name) {
                                var image = true;
                                if (images.length > 0) {
                                    for (e = 0; e < images.length; e++) {
                                        if (images[e].name == name) {
                                            image = false;
                                            break;
                                        }
                                    }
                                }
                                return image;
                            }
                        </script>

                        <script>
                            function showAlertOferta() {
                                Swal.fire({
                                    title: '&#191;Est&aacutes seguro?',
                                    html: '<p>&#191;Seguro que deseas agregar una nueva Oferta?</p>',
                                    icon: 'question',
                                    showCancelButton: true,
                                    confirmButtonColor: '#00D427',
                                    cancelButtonColor: '#d33',
                                    confirmButtonText: 'Continuar',
                                    cancelButtonText: 'Cancelar'
                                }).then((result) => {
                                    if (result.isConfirmed) {
                                        document.formOffer.submit();
                                        Swal.fire(
                                            'Agregado!',
                                            'Ha sido agregada una Oferta.',
                                            'success'
                                        )
                                    } else {
                                        Swal.fire(
                                            'Cancelado!',
                                            'No se ha agregado la Oferta.',
                                            'error'
                                        )
                                    }
                                })
                            }

                            function showAlert() {
                                Swal.fire({
                                    title: '&#191;Est&aacutes seguro?',
                                    html: '<p>&#191;Seguro que deseas salir?</p>',
                                    icon: 'question',
                                    showCancelButton: true,
                                    confirmButtonColor: '#00D427',
                                    cancelButtonColor: '#d33',
                                    confirmButtonText: 'Continuar',
                                    cancelButtonText: 'Cancelar'
                                }).then((result) => {
                                    if (result.isConfirmed) {
                                        Swal.fire({
                                            title: 'Saliendo...',
                                            icon: 'success'
                                        }
                                        );
                                        setTimeout(function () {
                                            window.location.href = "ServletOfertas?accion=listar-Offer";
                                        }, 2000);
                                    } else {
                                        Swal.fire({
                                            title: 'Se cancelo correctamente!',
                                            icon: 'error'
                                        }
                                        );
                                    }
                                })
                            }
                        </script>
                </body>
                <% } %>

            </html>
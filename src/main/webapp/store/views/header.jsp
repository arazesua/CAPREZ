<style>
    header {
        background-color: #ccc !important;
        margin: 0;
        padding: 0;
    }

    .busqueda {
        margin: 0 auto;
        width: 100%;
        display: block !important;
    }

    li a {
        color: rgb(51, 51, 51) !important;
        text-transform: uppercase !important;
    }

    li a:hover {
        color: #000 !important;
        transition: .3s;
        transform: scale(1.1);
        text-transform: uppercase !important;
    }
</style>


<header class="p-3">
    <div class="container">
        <div class="d-flex flex-wrap align-items-center justify-content-center justify-content-lg-start">
            <div class="img-center" style="margin: 0 auto;margin-bottom: 2vh;">
                <img src="https://upload.wikimedia.org/wikipedia/commons/5/54/Logo-utez.png" width="200vw" alt="404">
            </div>
            <div class="busqueda">
                <form class="d-flex flex-wrap align-items-center justify-content-center justify-content-lg-start"
                    action="Store" method="get">
                    <input type="hidden" name="accion" value="buscar" style="display: none;visibility: hidden;">
                    <div class="input-group mb-3">
                        <input type="text" name="busqueda" class="form-control" placeholder="Buscar..."
                            aria-label="Recipient's username" aria-describedby="button-addon2">
                        <button class="btn btn-primary" type="submit" id="button-addon2"><svg
                                xmlns="http://www.w3.org/2000/svg" width="16" height="16" fill="currentColor"
                                class="bi bi-search" viewBox="0 0 16 16">
                                <path
                                    d="M11.742 10.344a6.5 6.5 0 1 0-1.397 1.398h-.001c.03.04.062.078.098.115l3.85 3.85a1 1 0 0 0 1.415-1.414l-3.85-3.85a1.007 1.007 0 0 0-.115-.1zM12 6.5a5.5 5.5 0 1 1-11 0 5.5 5.5 0 0 1 11 0z" />
                            </svg></button>
                    </div>
                </form>
            </div>

            <div class="container-fluid pb-3">
                <ul class="nav col-12 col-lg-auto me-lg-auto mb-2 justify-content-center mb-md-0">
                    <li><a href="Store?accion=inicio" class="nav-link px-2">Inicio</a></li>
                    <li><a href="Store?accion=ofertas" class="nav-link px-2">Ofertas</a></li>
                    <c:forEach var="listado" items="${listado}">
                        <c:if test="${listado.getStatus()}">
                            <li><a href="Store?accion=categoria&cate=${listado.getCategoria()}" class="nav-link px-2">
                                    <c:out value="${listado.getCategoria()}"></c:out>
                                </a></li>
                        </c:if>
                    </c:forEach>
                </ul>
            </div>

        </div>
    </div>
</header>
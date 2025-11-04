<%-- 
    Document   : frmUsuario
    Created on : 2/11/2025, 10:34:18 p. m.
    Author     : Usuario
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
   <head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-Yh5I5e/K8tJ/wN5n5f3/jN9S8p5L4O9lV+J9O+k8j5kL6Vv5Qz6T/eNnN4N5N7p" crossorigin="anonymous"></script>
    
    <title>JSP Page</title>
</head>
<body>
    <div class="container">
        <div class="row">
            <div class="col-12">
                <form action="${pageContext.request.contextPath}/HuespedController?method=POST">
                    
                    <label>Nombre</label>
                    <input class="form-control" type="text" name="txtNombre">
                    
                    <label>Dirección</label>
                    <input class="form-control" type="text" name="txtDireccion">
                    
                    <label>Contacto</label>
                    <input class="form-control" type="text" name="txtContacto">
                    
                    <input class="btn-primary" type="submit" value="crear">
                </form>
            </div>
        </div>
    </div>
</body>
</html>
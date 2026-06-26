<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Gestión de Envíos</title>

<link
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

</head>

<body class="bg-dark text-white">

<div class="container mt-5">

    <h1 class="mb-4">Gestión de Pedidos</h1>

    <table class="table table-dark table-striped">

        <thead>
            <tr>
                <th>ID</th>
                <th>Cliente</th>
                <th>Estado</th>
                <th>Delivery</th>
                <th>Acciones</th>
            </tr>
        </thead>

        <tbody id="tablaPedidos">

        </tbody>

    </table>

</div>

<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>

<script>

function entregarPedido(id) {

    $.ajax({

        url: "/deliveryapp/pedidos",
        type: "POST",

        data: {
            id: id
        },

        success: function() {

            location.reload();
        }

    });
}

function asignarDelivery(id) {

    let delivery = $("#delivery" + id).val();

    $.ajax({

        url: "/deliveryapp/pedidos",
        type: "POST",

        data: {

            accion: "asignar",
            id: id,
            delivery: delivery
        },

        success: function() {

            location.reload();
        }

    });
}


$(document).ready(function () {

    $.ajax({

        url: "/deliveryapp/pedidos",
        type: "GET",

        success: function (data) {

            console.log(data);

            let filas = "";

            for (let i = 0; i < data.length; i++) {

                filas += "<tr>";

                filas += "<td>" + data[i].id + "</td>";
                filas += "<td>" + data[i].cliente + "</td>";
                filas += "<td>" + data[i].estado + "</td>";
                filas += "<td>" + data[i].delivery + "</td>";

                filas += "<td>";

                filas += "<select id='delivery" + data[i].id + "' class='form-select mb-2'>";

                filas += "<option>Lucas</option>";
                filas += "<option>Matias</option>";
                filas += "<option>Juan</option>";

                filas += "</select>";

                filas += "<button class='btn btn-primary me-2' onclick='asignarDelivery(" + data[i].id + ")'>";
                filas += "Asignar";
                filas += "</button>";

                filas += "<button class='btn btn-success' onclick='entregarPedido(" + data[i].id + ")'>";
                filas += "Entregar";
                filas += "</button>";

                filas += "</td>";
                filas += "Entregar";
                filas += "</button>";
                filas += "</td>";

                filas += "</tr>";
            }

            $("#tablaPedidos").html(filas);
        }

    });

});

</script>

</body>
</html>
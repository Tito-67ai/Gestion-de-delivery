function getInicial(nombre) {
  return nombre ? nombre.charAt(0).toUpperCase() : '?';
}

function getColorAvatar(nombre) {
  var colores = [
    'linear-gradient(135deg, #667eea, #764ba2)',
    'linear-gradient(135deg, #f093fb, #f5576c)',
    'linear-gradient(135deg, #4facfe, #00f2fe)',
    'linear-gradient(135deg, #43e97b, #38f9d7)',
    'linear-gradient(135deg, #fa709a, #fee140)'
  ];
  var idx = nombre ? nombre.charCodeAt(0) % colores.length : 0;
  return colores[idx];
}


function entregarPedido(id) {
  $.ajax({
    url: "/deliveryapp/pedidos",
    type: "POST",
    data: { accion: "entregar", id: id },
    success: function() {
      location.reload();
    }
  });
}

function asignarDelivery(id) {
  var delivery = $("#delivery" + id).val();
  $.ajax({
    url: "/deliveryapp/pedidos",
    type: "POST",
    data: { accion: "asignar", id: id, delivery: delivery },
    success: function() {
      location.reload();
    }
  });
}

function cargarPedidos() {
  $.ajax({
    url: "/deliveryapp/pedidos",
    type: "GET",
    success: function(data) {

      $("#contadorPedidos").text(data.length + " pedido" + (data.length !== 1 ? "s" : ""));

      if (data.length === 0) {
        $("#listaPedidos").html(
          '<div class="empty-state">' +
          '<div class="empty-icon">📦</div>' +
          '<div>No hay pedidos disponibles</div>' +
          '</div>'
        );
        return;
      }

      var html = "";

      for (var i = 0; i < data.length; i++) {
        var p = data[i];
        var esEntregado = p.estado === "Entregado";

        var badgeEstado = esEntregado
          ? '<span class="badge-estado badge-entregado">&#10003; Entregado</span>'
          : '<span class="badge-estado badge-pendiente">&#9679; Pendiente</span>';

        var deliveryLabel = (p.delivery && p.delivery !== "Sin asignar")
          ? '<span>&#128666; ' + p.delivery + '</span>'
          : '<span style="color:#dadbdd;">Sin asignar</span>';

        var btnEntregar = !esEntregado
          ? '<button class="btn-entregar" onclick="entregarPedido(' + p.id + ')">Entregar</button>'
          : '';

        html += '<div class="pedido-card">';

        // Avatar
        html += '<div class="pedido-avatar" style="background:' + getColorAvatar(p.cliente) + '">';
        html += getInicial(p.cliente);
        html += '</div>';

        // Info
        html += '<div class="pedido-info">';
        html += '<div class="pedido-nombre">' + p.cliente + '</div>';
        html += '<div class="pedido-meta">';
        html += '<span class="pedido-id"># ' + p.id + '</span>';
        html += badgeEstado;
        html += deliveryLabel;
        html += '</div>';
        html += '</div>';

        // Acciones
        html += '<div class="pedido-acciones">';
        html += '<select id="delivery' + p.id + '" class="select-delivery">';
        html += '<option>Lucas</option>';
        html += '<option>Matias</option>';
        html += '<option>Juan</option>';
        html += '</select>';
        html += '<button class="btn-asignar" onclick="asignarDelivery(' + p.id + ')">Asignar</button>';
        html += btnEntregar;
        html += '</div>';

        html += '</div>';
      }

      $("#listaPedidos").html(html);
    },
    error: function() {
      $("#listaPedidos").html(
        '<div class="empty-state">' +
        '<div class="empty-icon">⚠️</div>' +
        '<div>Error al cargar los pedidos. Verifica que hayas iniciado sesion.</div>' +
        '</div>'
      );
    }
  });
}


$(document).ready(function() {
  if ($("#listaPedidos").length) {
    cargarPedidos();
  }
});

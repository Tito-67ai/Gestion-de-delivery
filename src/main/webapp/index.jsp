<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>DeliveryApp - Gestion de Pedidos</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="css/styles.css">
</head>
<body>

  <!-- NAVBAR -->
  <div class="navbar-custom">
    <div class="navbar-logo">delivery<span>app</span></div>
    <div class="navbar-user">
      <div class="avatar">A</div>
      <span>Panel de gestion</span>
    </div>
  </div>

  <!-- PAGE WRAPPER -->
  <div class="page-wrapper">

    <!-- SIDEBAR -->
    <div class="sidebar">
      <div class="sidebar-title">Estado</div>
      <div class="sidebar-item active">Todos los pedidos</div>
      <div class="sidebar-item">
        <span class="sidebar-dot pendiente"></span> Pendientes
      </div>
      <div class="sidebar-item">
        <span class="sidebar-dot entregado"></span> Entregados
      </div>

      <div class="divider-sidebar"></div>

      <div class="sidebar-title">Delivery</div>
      <div class="sidebar-item">Lucas</div>
      <div class="sidebar-item">Matias</div>
      <div class="sidebar-item">Juan</div>
    </div>

    <!-- MAIN CONTENT -->
    <div class="main-content">

      <div class="page-header">
        <div>
          <div class="page-title">Gestion de Pedidos</div>
          <div class="page-subtitle">Administra y asigna los envios</div>
        </div>
        <span class="badge-count" id="contadorPedidos">Cargando...</span>
      </div>

      <div id="listaPedidos">
        <div class="loading">Cargando pedidos...</div>
      </div>

    </div>
  </div>

  <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
  <script src="js/app.js"></script>

</body>
</html>

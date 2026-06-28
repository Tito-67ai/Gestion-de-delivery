<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>DeliveryApp - Login</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="css/styles.css">
</head>
<body>

  <div class="login-wrapper">
    <div class="login-card">

      <div class="login-logo">delivery<span>app</span></div>
      <div class="login-subtitle">Gestion de pedidos y envios</div>

      <form action="login" method="post">

        <div class="mb-3">
          <label class="form-label">Usuario</label>
          <input type="text" name="usuario" class="form-control" placeholder="Ingresa tu usuario">
        </div>

        <div class="mb-4">
          <label class="form-label">Contrasena</label>
          <input type="password" name="password" class="form-control" placeholder="Ingresa tu contrasena">
        </div>

        <button type="submit" class="btn-login">Ingresar</button>

      </form>

      <div class="divider"></div>

      <div class="hint">
        Perfiles disponibles:
        <span class="badge-rol">ADMIN</span>
        <span class="badge-rol">DELIVERY</span>
      </div>

    </div>
  </div>

</body>
</html>

Feature: Mock del microservicio de congelaciones Vitala

  Scenario: pathMatches('/congelaciones') && methodIs('post')
    * def req = request
    * def evaluar =
      """
      function(r) {
        var esInactivaOMora = r.estadoMembresia !== 'ACTIVA' || r.pagosPendientes === true;
        var diasValidos = r.dias >= 7 && r.dias <= 60;
        var inicioValido = r.diasAnticipacion >= 1 && r.diasAnticipacion <= 30;

        if (esInactivaOMora) {
          return {
            status: 400,
            body: { estado: 'RECHAZADA', motivo: 'Membresía inactiva o con pagos pendientes' }
          };
        } else if (!diasValidos) {
          return {
            status: 400,
            body: { estado: 'RECHAZADA', motivo: 'La congelación normal debe durar entre 7 y 60 días' }
          };
        } else if (!inicioValido) {
          return {
            status: 400,
            body: { estado: 'RECHAZADA', motivo: 'La fecha de inicio debe ser entre mañana (+1) y 30 días' }
          };
        } else {
          return {
            status: 201,
            body: { estado: 'APROBADA', diasCongelados: r.dias, diasAnticipacion: r.diasAnticipacion }
          };
        }
      }
      """
    * def res = evaluar(req)
    * def responseStatus = res.status
    * def response = res.body
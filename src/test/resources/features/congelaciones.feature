Feature: Reglas de negocio - Congelación de membresías (CP-04 y CP-09)

  Background:
    * url baseUrl

  @CP-04 @Critico
  Scenario: Aprobar congelación normal de 60 días exactos
    Given path 'congelaciones'
    And request { afiliadoId: 'AF-1004', estadoMembresia: 'ACTIVA', pagosPendientes: false, diasCongeladosAnio: 0, motivoMedico: false, dias: 60, diasAnticipacion: 1 }
    When method post
    Then status 201
    And match response.estado == 'APROBADA'
    And match response.diasCongelados == 60

  @CP-09 @Alto
  Scenario Outline: Rechazar congelación por <caso>
    Given path 'congelaciones'
    And request { afiliadoId: 'AF-1009', estadoMembresia: '<estadoMembresia>', pagosPendientes: <pagosPendientes>, dias: 15, diasAnticipacion: 1 }
    When method post
    Then status 400
    And match response.estado == 'RECHAZADA'
    And match response.motivo == 'Membresía inactiva o con pagos pendientes'

    Examples:
      | caso               | estadoMembresia | pagosPendientes |
      | membresía inactiva | INACTIVA        | false           |
      | pagos pendientes   | ACTIVA          | true            |
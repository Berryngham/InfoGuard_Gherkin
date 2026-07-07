Feature: Detección automática de Fake News
  Como usuario que consume noticias digitales,
  quiero que InfoGuard detecte automáticamente posibles noticias falsas,
  para conocer rápidamente el nivel de confiabilidad antes de compartir la información.

  Scenario Outline: Detección automática de una noticia digital
    Given el usuario se encuentra visualizando una <tipo_noticia> en su navegador
    And la extensión InfoGuard se encuentra <estado_extension>
    When InfoGuard analiza automáticamente el contenido
    Then el sistema identifica posibles señales de desinformación
    And muestra un <nivel_riesgo>
    And presenta un <resultado_analisis>
    And el tiempo de respuesta es menor a <tiempo_maximo>

    Examples:
      | tipo_noticia                 | estado_extension | nivel_riesgo | resultado_analisis            | tiempo_maximo |
      | noticia política             | activa           | Alto         | Posible Fake News             | 3 segundos    |
      | noticia de salud             | activa           | Medio        | Contenido Dudoso              | 3 segundos    |
      | noticia científica oficial   | activa           | Bajo         | Contenido Confiable           | 3 segundos    |


  Scenario Outline: La extensión no puede analizar una noticia
    Given el usuario se encuentra visualizando una <tipo_contenido>
    And la extensión InfoGuard se encuentra <estado_extension>
    When intenta realizar el análisis automático
    Then el sistema informa que el análisis no pudo completarse
    And muestra el mensaje <mensaje_error>

    Examples:
      | tipo_contenido               | estado_extension | mensaje_error                                  |
      | página sin conexión          | activa           | No fue posible analizar el contenido.          |
      | sitio web no compatible      | activa           | El sitio no es compatible con el análisis.     |
      | noticia cargando             | activa           | Espere a que la página termine de cargar.      |
      | noticia digital              | desactivada      | Active la extensión InfoGuard para analizar.   |






Feature: Análisis de URL

  Como usuario que navega por internet diariamente,
  quiero analizar una URL mediante InfoGuard,
  para verificar si la información contenida es confiable antes de acceder o compartirla.

  Scenario Outline: Verificación de la confiabilidad de una URL

    Given el usuario dispone de una <url> para analizar
    And la extensión InfoGuard se encuentra <estado_extension>
    When el usuario ingresa la URL en InfoGuard
    Then el sistema analiza el contenido del sitio web
    And muestra un <nivel_confiabilidad>
    And presenta un <resultado_analisis>

    Examples:
      | url                                 | estado_extension | nivel_confiabilidad | resultado_analisis               |
      | https://www.bbc.com                 | activa           | Alto                | Sitio confiable                  |
      | https://www.gob.pe                  | activa           | Alto                | Fuente oficial verificada        |
      | https://www.noticias-desconocidas.com | activa         | Bajo                | Posible sitio no confiable       |
      | https://www.fake-news-test.com      | activa           | Muy Bajo            | Riesgo alto de desinformación    |


  Scenario Outline: No es posible analizar la URL ingresada

    Given el usuario ingresa una <url>
    And la extensión InfoGuard se encuentra <estado_extension>
    When solicita verificar la URL
    Then el sistema no realiza el análisis
    And muestra el mensaje <mensaje_error>

    Examples:
      | url                  | estado_extension | mensaje_error                                    |
      |                      | activa           | Debe ingresar una URL válida.                    |
      | texto cualquiera     | activa           | El formato de la URL es incorrecto.              |
      | https://pagina.com   | desactivada      | Active la extensión InfoGuard para continuar.    |
      | https://sitio.test   | sin conexión     | No fue posible conectar con el servicio.         |






Feature: Análisis de texto de noticias

  Como usuario que recibe noticias mediante redes sociales,
  quiero ingresar el texto de una noticia en InfoGuard,
  para validar su veracidad antes de compartir la información.

  Scenario Outline: Verificación de una noticia mediante texto

    Given el usuario dispone del <texto_noticia>
    And la extensión InfoGuard se encuentra <estado_extension>
    When el usuario copia y pega el contenido en InfoGuard
    Then el sistema procesa el texto ingresado
    And genera un <nivel_confiabilidad>
    And muestra un <resultado_analisis>

    Examples:
      | texto_noticia                                               | estado_extension | nivel_confiabilidad| resultado_analisis           |
      | Noticia respaldada por medios oficiales                     | activa           | Alto               | Contenido confiable          |
      | Noticia con información parcialmente verificada             | activa           | Medio              | Contenido dudoso             |
      | Noticia con afirmaciones falsas y sin fuentes verificadas   | activa           | Bajo               | Posible Fake News            |
      | Texto con información manipulada                            | activa           | Muy Bajo           | Alto riesgo de desinformación|


  Scenario Outline: El texto ingresado no puede ser analizado

    Given el usuario ingresa un <texto_noticia>
    And la extensión InfoGuard se encuentra <estado_extension>
    When solicita verificar el contenido
    Then el sistema no realiza el análisis
    And muestra el mensaje <mensaje_error>

    Examples:
      | texto_noticia | estado_extension | mensaje_error                                       |
      |               | activa           | Debe ingresar el texto de una noticia.              |
      | abc           | activa           | El contenido es insuficiente para el análisis.      |
      | Texto válido  | desactivada      | Active la extensión InfoGuard para continuar.       |
      | Texto válido  | sin conexión     | No fue posible conectar con el servicio de análisis.|






Feature: Verificación de credibilidad de una fuente

  Como usuario que consume noticias digitales,
  quiero consultar la credibilidad de una fuente informativa,
  para determinar si la información proviene de un sitio confiable.

  Scenario Outline: Consulta de la credibilidad de una fuente

    Given el usuario desea verificar la <fuente_informativa>
    And la extensión InfoGuard se encuentra <estado_extension>
    When el usuario solicita analizar la fuente
    Then el sistema evalúa la credibilidad del sitio
    And muestra un <nivel_credibilidad>
    And presenta <informacion_adicional>

    Examples:
      | fuente_informativa              | estado_extension | nivel_credibilidad | informacion_adicional                         |
      | BBC News                        | activa           | Alto               | Fuente oficial con alta confiabilidad         |
      | Gobierno del Perú               | activa           | Alto               | Sitio gubernamental verificado                |
      | Blog de noticias desconocido    | activa           | Medio              | Información parcialmente verificada           |
      | Sitio reportado por fake news   | activa           | Bajo               | Se detectaron antecedentes de desinformación  |


  Scenario Outline: No es posible verificar la fuente informativa

    Given el usuario ingresa la <fuente_informativa>
    And la extensión InfoGuard se encuentra <estado_extension>
    When solicita consultar la credibilidad de la fuente
    Then el sistema no puede completar la verificación
    And muestra el mensaje <mensaje_error>

    Examples:
      | fuente_informativa | estado_extension | mensaje_error                                       |
      |                    | activa           | Debe ingresar una fuente válida.                    |
      | Fuente inválida    | activa           | No fue posible identificar la fuente ingresada.     |
      | BBC News           | desactivada      | Active la extensión InfoGuard para continuar.       |
      | Gobierno del Perú  | sin conexión     | No fue posible conectar con el servicio de análisis.|






Feature: Comparación con fuentes verificadas

  Como usuario que desea comprobar la autenticidad de una noticia,
  quiero que InfoGuard compare automáticamente la información con fuentes verificadas,
  para confirmar si el contenido coincide con información publicada por medios confiables.

  Scenario Outline: Comparar una noticia con fuentes verificadas

    Given el usuario analiza una <noticia>
    And la extensión InfoGuard se encuentra <estado_extension>
    When el usuario solicita comparar la información
    Then el sistema busca noticias similares en fuentes verificadas
    And muestra un <resultado_comparacion>
    And presenta <cantidad_fuentes> relacionadas

    Examples:
      | noticia                                 | estado_extension | resultado_comparacion                       | cantidad_fuentes |
      | Noticia publicada por un medio oficial  | activa           | Coincide con fuentes verificadas            | 5 fuentes        |
      | Noticia parcialmente verificada          | activa           | Coincidencia parcial encontrada            | 3 fuentes        |
      | Noticia sin respaldo periodístico        | activa           | No se encontraron coincidencias confiables | 0 fuentes        |
      | Noticia viral en redes sociales          | activa           | Se encontraron inconsistencias             | 2 fuentes        |


  Scenario Outline: No es posible realizar la comparación

    Given el usuario intenta comparar una <noticia>
    And la extensión InfoGuard se encuentra <estado_extension>
    When solicita la comparación con fuentes verificadas
    Then el sistema no puede completar la comparación
    And muestra el mensaje <mensaje_error>

    Examples:
      | noticia             | estado_extension | mensaje_error                                           |
      |                     | activa           | Debe ingresar una noticia para realizar la comparación. |
      | Texto muy corto     | activa           | La información es insuficiente para comparar.           |
      | Noticia válida      | desactivada      | Active la extensión InfoGuard para continuar.           |
      | Noticia válida      | sin conexión     | No fue posible acceder al servicio de verificación.     |






Feature: Clasificación de noticias

  Como usuario que analiza noticias con InfoGuard,
  quiero que el sistema clasifique automáticamente el nivel de confiabilidad de una noticia,
  para identificar rápidamente si el contenido es confiable, dudoso o falso.

  Scenario Outline: Clasificación automática de una noticia

    Given el usuario analiza una <noticia>
    And la extensión InfoGuard se encuentra <estado_extension>
    When el sistema finaliza el análisis de la noticia
    Then InfoGuard clasifica el contenido como <clasificacion>
    And muestra un <nivel_riesgo>
    And presenta una <descripcion_resultado>

    Examples:
      | noticia                                    | estado_extension| clasificacion | nivel_riesgo | descripcion_resultado                              |
      | Comunicado oficial del Ministerio de Salud | activa          | Confiable     | Bajo         | La noticia coincide con fuentes verificadas.       |
      | Publicación con información incompleta     | activa          | Dudosa        | Medio        | Se encontraron inconsistencias en el contenido.    |
      | Noticia viral sin fuente identificada      | activa          | Falsa         | Alto         | Se detectaron múltiples indicios de desinformación.|
      | Artículo respaldado por medios oficiales   | activa          | Confiable     | Bajo         | La información fue verificada correctamente.       |


  Scenario Outline: No es posible clasificar la noticia

    Given el usuario intenta analizar una <noticia>
    And la extensión InfoGuard se encuentra <estado_extension>
    When el sistema intenta clasificar el contenido
    Then la clasificación no puede realizarse
    And muestra el mensaje <mensaje_error>

    Examples:
      | noticia          | estado_extension | mensaje_error                                          |
      |                  | activa           | Debe ingresar una noticia para realizar el análisis.   |
      | Texto muy corto  | activa           | La información es insuficiente para clasificarla.      |
      | Noticia válida   | desactivada      | Active la extensión InfoGuard para continuar.          |
      | Noticia válida   | sin conexión     | No fue posible acceder al servicio de clasificación.   |






Feature: Notificaciones en tiempo real

  Como usuario que navega por internet,
  quiero recibir notificaciones en tiempo real cuando InfoGuard detecte contenido sospechoso,
  para tomar decisiones informadas antes de consumir o compartir información.

  Scenario Outline: Mostrar notificación al detectar contenido sospechoso

    Given el usuario navega por una <pagina_web>
    And la extensión InfoGuard se encuentra <estado_extension>
    When el sistema detecta un <nivel_riesgo>
    Then InfoGuard muestra una notificación inmediata
    And indica el nivel de riesgo detectado
    And presenta la recomendación <recomendacion>

    Examples:
      | pagina_web                     | estado_extension | nivel_riesgo | recomendacion                              |
      | Portal de noticias desconocido | activa           | Alto         | Evite compartir esta información           |
      | Blog sin fuentes verificadas   | activa           | Medio        | Verifique la información antes de difundir |
      | Sitio oficial gubernamental    | activa           | Bajo         | La información parece confiable            |
      | Noticia viral en redes sociales| activa           | Alto         | Revise fuentes verificadas relacionadas    |


  Scenario Outline: No es posible mostrar la notificación

    Given el usuario navega por una <pagina_web>
    And la extensión InfoGuard se encuentra <estado_extension>
    When se detecta contenido sospechoso
    Then el sistema no puede mostrar la notificación
    And presenta el mensaje <mensaje_error>

    Examples:
      | pagina_web                    | estado_extension | mensaje_error                                      |
      | Portal de noticias            | desactivada      | Active la extensión InfoGuard para recibir alertas |
      | Sitio web cualquiera          | sin conexión     | No fue posible conectar con el servicio            |
      | Página cargando contenido     | activa           | Espere a que la página termine de cargar           |






Feature: Revisar historial de análisis

  Como usuario frecuente de InfoGuard,
  quiero consultar el historial de análisis realizados,
  para revisar los resultados obtenidos anteriormente sin volver a analizar las noticias.

  Scenario Outline: Consultar el historial de análisis

    Given el usuario ha realizado <cantidad_analisis> previamente
    And la extensión InfoGuard se encuentra <estado_extension>
    When el usuario accede a la sección Historial
    Then el sistema muestra la lista de análisis realizados
    And cada registro presenta la <informacion_mostrada>

    Examples:
      | cantidad_analisis | estado_extension | informacion_mostrada                                   |
      | 10 análisis       | activa           | fecha, fuente, nivel de riesgo y resultado             |
      | 5 análisis        | activa           | fecha, URL analizada y clasificación                   |
      | 1 análisis        | activa           | información completa del análisis                      |
      | 0 análisis        | activa           | mensaje indicando que no existen análisis registrados  |


  Scenario Outline: No es posible acceder al historial

    Given el usuario intenta ingresar a la sección Historial
    And la extensión InfoGuard se encuentra <estado_extension>
    When solicita visualizar los análisis realizados
    Then el sistema no puede mostrar el historial
    And presenta el mensaje <mensaje_error>

    Examples:
      | estado_extension | mensaje_error                                                |
      | desactivada      | Active la extensión InfoGuard para continuar.                |
      | sin conexión     | No fue posible recuperar el historial de análisis.           |
      | error interno    | Ocurrió un error al cargar el historial. Intente nuevamente. |






Feature: Exportar reportes

  Como usuario de InfoGuard,
  quiero exportar los resultados de los análisis realizados,
  para conservar un registro y compartir la información cuando sea necesario.

  Scenario Outline: Exportar un reporte de análisis

    Given el usuario dispone de un historial con <cantidad_analisis>
    And la extensión InfoGuard se encuentra <estado_extension>
    When el usuario selecciona la opción Exportar reporte
    Then el sistema genera un archivo en formato <formato>
    And el reporte incluye la <informacion_exportada>
    And el archivo queda disponible para su descarga

    Examples:
      | cantidad_analisis | estado_extension | formato | informacion_exportada                              |
      | 10 análisis       | activa           | PDF     | fecha, fuente, nivel de riesgo y resultado         |
      | 5 análisis        | activa           | PDF     | URL analizada, clasificación y recomendaciones     |
      | 1 análisis        | activa           | PDF     | información completa del análisis                  |


  Scenario Outline: No es posible exportar el reporte

    Given el usuario intenta exportar un reporte
    And la extensión InfoGuard se encuentra <estado_extension>
    When selecciona la opción Exportar reporte
    Then el sistema no genera el archivo
    And muestra el mensaje <mensaje_error>

    Examples:
      | estado_extension | mensaje_error                                                |
      | desactivada      | Active la extensión InfoGuard para continuar.                |
      | sin conexión     | No fue posible generar el reporte en este momento.           |
      | activa           | No existen análisis disponibles para exportar.               |






Feature: Descargar resultados en PDF

  Como usuario de InfoGuard,
  quiero descargar en formato PDF los resultados de un análisis realizado,
  para conservar un respaldo del análisis y compartirlo cuando sea necesario.

  Scenario Outline: Descargar un reporte en formato PDF

    Given el usuario dispone de un reporte de análisis generado
    And la extensión InfoGuard se encuentra <estado_extension>
    When el usuario selecciona la opción Descargar PDF
    Then el sistema genera correctamente el archivo PDF
    And el documento contiene la <informacion_incluida>
    And el archivo queda almacenado en la ubicación seleccionada por el usuario

    Examples:
      | estado_extension | informacion_incluida                                             |
      | activa           | fecha, fuente, nivel de riesgo y resultado del análisis          |
      | activa           | URL analizada, clasificación y recomendaciones                   |
      | activa           | información completa del análisis realizado                      |


  Scenario Outline: No es posible descargar el reporte en PDF

    Given el usuario intenta descargar un reporte
    And la extensión InfoGuard se encuentra <estado_extension>
    When selecciona la opción Descargar PDF
    Then el sistema no genera el archivo PDF
    And muestra el mensaje <mensaje_error>

    Examples:
      | estado_extension | mensaje_error                                              |
      | desactivada      | Active la extensión InfoGuard para continuar.              |
      | sin conexión     | No fue posible generar el archivo PDF.                     |
      | activa           | No existe ningún reporte disponible para descargar.        |
# ZERNYX Windows Toolkit

ZERNYX Windows Toolkit es una consola tecnica desarrollada en CMD/BAT para realizar tareas basicas y avanzadas de mantenimiento, diagnostico, reparacion y configuracion sobre equipos Windows.

El proyecto fue creado con el objetivo de centralizar comandos frecuentes de soporte tecnico en una herramienta simple, portable, ordenada y facil de ejecutar.

---

## Autor

Creado por Matias Frutos.

Proyecto desarrollado para uso tecnico, mantenimiento preventivo, diagnostico operativo y administracion basica de sistemas Windows.

---

## Para que sirve

ZERNYX Windows Toolkit sirve para ejecutar desde una consola interactiva diferentes tareas comunes de soporte tecnico, sin necesidad de escribir comandos manualmente.

Permite trabajar sobre areas como:

- Sistema
- Limpieza
- Red
- Reparacion
- Seguridad
- Administracion
- Energia
- Backup
- Herramientas administrativas

Es util para tecnicos, administradores, soporte interno, mantenimiento de PCs, notebooks de trabajo y entornos donde se requiere una respuesta rapida ante problemas comunes de Windows.

---

## Caracteristicas principales

- Consola interactiva desde CMD.
- Validacion automatica de permisos de administrador.
- Menu separado por areas.
- Comentarios internos en el codigo.
- Registro de actividad en logs.
- Generacion de reportes tecnicos.
- Diagnostico de red.
- Limpieza de temporales.
- Reparacion con SFC y DISM.
- Gestion basica de firewall.
- Gestion basica de usuarios locales.
- Accesos rapidos a herramientas administrativas.
- Backup basico de carpetas de usuario.
- Estructura tecnica automatica en C:\ZERNYX_TOOLKIT.

---

## Requisitos

- Windows 10 o superior.
- CMD disponible.
- PowerShell disponible para algunas funciones.
- Permisos de administrador.
- Microsoft Defender activo para funciones de escaneo.
- Servicios nativos de Windows habilitados.

---

## Instalacion

Clonar el repositorio:

git clone https://github.com/tu-usuario/zernyx-windows-toolkit.git

Entrar a la carpeta:

cd zernyx-windows-toolkit

Ejecutar el archivo:

windows-toolkit.bat

Tambien se puede ejecutar manualmente:

Clic derecho sobre windows-toolkit.bat
Ejecutar como administrador

---

## Estructura sugerida del repositorio

zernyx-windows-toolkit/
|
|-- windows-toolkit.bat
|-- README.md
|-- LICENSE
|-- CHANGELOG.md
|
|-- docs/
|   |-- uso.md
|
|-- screenshots/
    |-- menu-principal.png

---

## Estructura generada en Windows

Al ejecutar el script, se crea automaticamente la siguiente estructura local:

C:\ZERNYX_TOOLKIT
|
|-- logs
|   |-- toolkit.log
|
|-- backups
|
|-- reportes
|
|-- drivers
|
|-- instaladores
|
|-- scripts
|
|-- documentacion

---

# Areas funcionales

---

## Area Sistema

Funciones orientadas a obtener informacion general, generar reportes y preparar el entorno tecnico.

| Opcion | Funcion | Descripcion |
|---|---|---|
| 1 | Ver informacion del sistema | Muestra usuario, hostname, version de Windows, CPU, memoria y discos |
| 10 | Crear punto de restauracion | Crea un punto de restauracion previo a cambios importantes |
| 13 | Diagnostico completo | Muestra informacion general, red, procesos y servicios |
| 37 | Exportar reporte del sistema | Genera un reporte tecnico en formato TXT |
| 38 | Crear carpeta tecnica | Crea estructura de trabajo en C:\ZERNYX_TOOLKIT |
| 42 | Ver actualizaciones instaladas | Lista hotfixes y actualizaciones aplicadas |
| 43 | Abrir Windows Update | Abre la configuracion de Windows Update |

---

## Area Limpieza

Funciones orientadas a liberar espacio y limpiar archivos temporales.

| Opcion | Funcion | Descripcion |
|---|---|---|
| 2 | Limpiar archivos temporales | Elimina temporales del usuario, Windows y Prefetch |
| 15 | Vaciar papelera | Vacia la papelera de reciclaje |
| 16 | Limpiar cache Windows Update | Limpia cache de actualizaciones y reinicia servicios relacionados |

---

## Area Red

Funciones para diagnostico, reparacion y reporte de conectividad.

| Opcion | Funcion | Descripcion |
|---|---|---|
| 3 | Limpiar cache DNS | Ejecuta ipconfig /flushdns |
| 4 | Reiniciar configuracion de red | Libera IP, renueva IP y resetea Winsock/TCP-IP |
| 11 | Ver estado de red | Muestra configuracion IP y pruebas de conexion |
| 14 | Reparar red avanzada | Resetea DNS, Winsock, TCP/IP y proxy WinHTTP |
| 44 | Liberar / renovar IP / DNS | Ejecuta reparacion rapida de conectividad |
| 45 | Ver puertos activos | Ejecuta netstat -ano |
| 46 | Ver adaptadores de red | Lista interfaces de red |
| 47 | Reiniciar adaptadores | Reinicia adaptadores activos |
| 50 | Reporte rapido de red | Exporta diagnostico de red en TXT |

---

## Area Reparacion

Funciones para reparar componentes y revisar discos.

| Opcion | Funcion | Descripcion |
|---|---|---|
| 7 | SFC | Ejecuta sfc /scannow |
| 8 | DISM | Ejecuta DISM /Online /Cleanup-Image /RestoreHealth |
| 27 | CHKDSK | Comprueba errores en una unidad |
| 28 | Estado SMART | Muestra estado basico del disco |

---

## Area Seguridad

Funciones relacionadas con firewall, Defender y acceso remoto.

| Opcion | Funcion | Descripcion |
|---|---|---|
| 21 | Activar escritorio remoto | Habilita conexiones RDP |
| 22 | Desactivar escritorio remoto | Bloquea conexiones RDP |
| 29 | Estado de Firewall | Muestra configuracion de firewall |
| 30 | Activar Firewall | Activa firewall en todos los perfiles |
| 31 | Desactivar Firewall | Desactiva firewall con confirmacion |
| 32 | Abrir Windows Defender | Abre Seguridad de Windows |
| 33 | Escaneo rapido Defender | Ejecuta escaneo rapido |
| 49 | Firewall avanzado | Abre consola avanzada de firewall |

---

## Area Administracion

Funciones de soporte operativo para usuarios, procesos, servicios y discos.

| Opcion | Funcion | Descripcion |
|---|---|---|
| 17 | Ver programas instalados | Lista programas instalados |
| 18 | Ver procesos activos | Lista procesos con tasklist |
| 19 | Matar proceso por nombre | Finaliza un proceso indicado |
| 20 | Ver servicios activos | Lista servicios iniciados |
| 23 | Ver usuarios locales | Lista usuarios locales |
| 24 | Crear usuario local | Crea usuario comun o administrador |
| 25 | Cambiar password | Cambia contrasena de usuario local |
| 26 | Ver discos y particiones | Muestra unidades y discos |
| 34 | Ver programas de inicio | Consulta entradas de inicio del registro |
| 35 | Reiniciar Explorer | Reinicia explorer.exe |
| 36 | Reiniciar cola de impresion | Reinicia servicio de impresion |
| 48 | Administrador de credenciales | Abre credenciales de Windows |

---

## Area Energia

Funciones relacionadas con rendimiento y estado energetico del equipo.

| Opcion | Funcion | Descripcion |
|---|---|---|
| 5 | Plan Alto rendimiento | Activa plan de energia de alto rendimiento |
| 6 | Desactivar hibernacion | Desactiva hibernacion y libera espacio |
| 40 | Apagar equipo | Apaga Windows con cuenta regresiva |
| 41 | Reiniciar equipo | Reinicia Windows con cuenta regresiva |

---

## Area Backup

Funciones basicas de respaldo local.

| Opcion | Funcion | Descripcion |
|---|---|---|
| 39 | Backup basico de usuario | Copia Escritorio, Documentos y Descargas |

Destino de backups:

C:\ZERNYX_TOOLKIT\backups

Nota:
Esta funcion no reemplaza una politica profesional de backup. Es una utilidad rapida para soporte tecnico o respaldo operativo puntual.

---

## Area Herramientas

Accesos rapidos a utilidades administrativas de Windows:

- Administrador de dispositivos.
- Servicios.
- Programas y caracteristicas.
- Configuracion de red.
- Administrador de tareas.
- Visor de eventos.
- Administrador de discos.
- Administracion de equipos.
- Politicas locales.
- Editor de registro.
- Administrador de credenciales.
- Firewall avanzado.
- Windows Update.

---

# Logs

El sistema registra acciones importantes en:

C:\ZERNYX_TOOLKIT\logs\toolkit.log

Ejemplo:

[26/04/2026 21:10:45] Toolkit iniciado correctamente
[26/04/2026 21:11:02] Consulta de informacion del sistema
[26/04/2026 21:13:18] Limpieza de temporales finalizada
[26/04/2026 21:15:44] Generar reporte de red

---

# Reportes

Los reportes tecnicos se guardan en:

C:\ZERNYX_TOOLKIT\reportes

Ejemplos:

reporte_sistema_26-04-2026_21-20-10.txt
reporte_red_26-04-2026_21-22-45.txt

---

# Uso recomendado

## Mantenimiento preventivo basico

1. Crear punto de restauracion.
2. Exportar reporte del sistema.
3. Limpiar archivos temporales.
4. Limpiar cache DNS.
5. Ejecutar SFC.
6. Ejecutar DISM.
7. Reiniciar equipo.

---

## Reparacion de red

1. Ver estado de red.
2. Generar reporte rapido de red.
3. Limpiar cache DNS.
4. Liberar / renovar IP.
5. Reparar red avanzada.
6. Reiniciar equipo.

---

## Diagnostico para soporte

1. Ver informacion del sistema.
2. Ver discos y particiones.
3. Ver estado SMART.
4. Ver procesos activos.
5. Ver servicios activos.
6. Exportar reporte del sistema.

---

# Advertencias

Este script puede modificar configuraciones del sistema operativo.

Usar con criterio tecnico especialmente en opciones como:

- Reset de red.
- Reparacion avanzada de red.
- Desactivar firewall.
- Crear usuarios locales.
- Cambiar passwords.
- Activar escritorio remoto.
- Limpiar cache de Windows Update.
- Apagar o reiniciar el equipo.

El script solicita confirmacion antes de ejecutar acciones sensibles.

---

# Buenas practicas

Antes de ejecutar acciones criticas:

1. Ejecutar como administrador.
2. Crear punto de restauracion.
3. Exportar reporte del sistema.
4. Verificar conectividad de red.
5. Revisar logs posteriores.

---

# Roadmap

Mejoras futuras sugeridas:

- Separar modulos en archivos independientes.
- Crear version PowerShell avanzada.
- Agregar interfaz visual.
- Exportar reportes en HTML.
- Agregar modo silencioso para tecnicos.
- Agregar perfiles de mantenimiento.
- Agregar instalador automatico.
- Agregar archivo de configuracion .ini.
- Agregar deteccion automatica de errores comunes.
- Agregar ejecucion remota controlada.
- Agregar dashboard web local.

---

# Contribuciones

Las contribuciones son bienvenidas.

Se puede colaborar mediante:

- Issues.
- Pull Requests.
- Nuevos modulos.
- Correcciones.
- Mejoras de documentacion.
- Optimizacion de comandos.
- Pruebas en distintas versiones de Windows.

---

# Licencia

Este proyecto puede distribuirse bajo licencia MIT.

Archivo sugerido:

LICENSE

Contenido sugerido:

MIT License

Copyright (c) 2026 Matias Frutos

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files, to deal in the Software
without restriction, including without limitation the rights to use, copy,
modify, merge, publish, distribute, sublicense, and/or sell copies of the
Software, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED AS IS, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
THE SOFTWARE.

---

# Estado del proyecto

Version inicial:

v1.0.0

Estado:

En desarrollo activo

---

# Disclaimer

ZERNYX Windows Toolkit se entrega como herramienta tecnica de apoyo.

El uso queda bajo responsabilidad del usuario, tecnico o administrador que lo ejecute.

No se garantiza compatibilidad total con todas las ediciones, idiomas o configuraciones de Windows.
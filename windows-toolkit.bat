@echo off
title ZERNYX Windows Toolkit
color 0A
setlocal enabledelayedexpansion

:: ============================================================
:: ZERNYX WINDOWS TOOLKIT
:: ============================================================
::
:: Creado por: Matias Frutos
:: Proyecto: ZERNYX Windows Toolkit
:: Tipo: Consola tecnica CMD/BAT para Windows
::
:: ------------------------------------------------------------
:: PARA QUE SIRVE
:: ------------------------------------------------------------
:: Esta herramienta sirve para centralizar tareas basicas y
:: avanzadas de soporte tecnico, diagnostico, mantenimiento,
:: configuracion y reparacion de equipos Windows.
::
:: Permite ejecutar acciones frecuentes desde una consola con
:: menu interactivo, evitando tener que escribir comandos manuales.
::
:: Areas principales:
::
:: [AREA SISTEMA]
:: - Informacion del sistema
:: - Diagnostico completo
:: - Reportes tecnicos
:: - Punto de restauracion
::
:: [AREA LIMPIEZA]
:: - Temporales
:: - Papelera
:: - Cache de Windows Update
::
:: [AREA RED]
:: - DNS
:: - IP
:: - Winsock
:: - TCP/IP
:: - Adaptadores
:: - Puertos
:: - Reporte de red
::
:: [AREA REPARACION]
:: - SFC
:: - DISM
:: - CHKDSK
:: - Estado SMART
::
:: [AREA SEGURIDAD]
:: - Firewall
:: - Windows Defender
:: - Escritorio remoto
::
:: [AREA ADMINISTRACION]
:: - Usuarios locales
:: - Procesos
:: - Servicios
:: - Programas instalados
:: - Programas de inicio
::
:: [AREA BACKUP]
:: - Backup basico de carpetas de usuario
::
:: [AREA HERRAMIENTAS]
:: - Accesos rapidos a herramientas administrativas de Windows
::
:: ------------------------------------------------------------
:: IMPORTANTE
:: ------------------------------------------------------------
:: Ejecutar siempre como ADMINISTRADOR.
:: Algunas acciones modifican configuraciones del sistema.
:: Usar con criterio tecnico.
::
:: ============================================================


:: ============================================================
:: AREA GLOBAL · VARIABLES GENERALES
:: ============================================================

set "TOOLKIT_NAME=ZERNYX WINDOWS TOOLKIT"
set "AUTHOR_NAME=Matias Frutos"
set "ROOT_DIR=C:\ZERNYX_TOOLKIT"
set "LOG_DIR=%ROOT_DIR%\logs"
set "BACKUP_DIR=%ROOT_DIR%\backups"
set "REPORT_DIR=%ROOT_DIR%\reportes"

if not exist "%ROOT_DIR%" mkdir "%ROOT_DIR%" >nul 2>&1
if not exist "%LOG_DIR%" mkdir "%LOG_DIR%" >nul 2>&1
if not exist "%BACKUP_DIR%" mkdir "%BACKUP_DIR%" >nul 2>&1
if not exist "%REPORT_DIR%" mkdir "%REPORT_DIR%" >nul 2>&1

set "LOG_FILE=%LOG_DIR%\toolkit.log"


:: ============================================================
:: AREA GLOBAL · VALIDACION DE ADMINISTRADOR
:: ============================================================

net session >nul 2>&1
if %errorlevel% neq 0 (
    cls
    echo ============================================================
    echo   %TOOLKIT_NAME%
    echo ============================================================
    echo.
    echo   Creado por: %AUTHOR_NAME%
    echo.
    echo   Este script necesita ejecutarse como ADMINISTRADOR.
    echo.
    echo   Clic derecho sobre el archivo .bat
    echo   y selecciona: "Ejecutar como administrador"
    echo.
    pause
    exit /b
)

call :LOG "Toolkit iniciado correctamente"


:: ============================================================
:: AREA GLOBAL · MENU PRINCIPAL
:: ============================================================

:MENU
cls
echo ============================================================
echo   %TOOLKIT_NAME%
echo ============================================================
echo   Creado por: %AUTHOR_NAME%
echo ============================================================
echo.
echo   Consola tecnica para mantenimiento, diagnostico,
echo   reparacion y configuracion basica de Windows.
echo.
echo ============================================================
echo   AREA SISTEMA
echo ============================================================
echo   [1]  Ver informacion del sistema
echo   [10] Crear punto de restauracion
echo   [13] Diagnostico completo del equipo
echo   [37] Exportar reporte del sistema
echo   [38] Crear carpeta tecnica en C:\
echo   [42] Ver actualizaciones instaladas
echo   [43] Abrir configuracion de Windows Update
echo.
echo ============================================================
echo   AREA LIMPIEZA
echo ============================================================
echo   [2]  Limpiar archivos temporales
echo   [15] Vaciar papelera
echo   [16] Limpiar cache de Windows Update
echo.
echo ============================================================
echo   AREA RED
echo ============================================================
echo   [3]  Limpiar cache DNS
echo   [4]  Reiniciar configuracion de red
echo   [11] Ver estado de red
echo   [14] Reparar red avanzada
echo   [44] Liberar IP / renovar IP / limpiar DNS
echo   [45] Ver puertos activos
echo   [46] Ver adaptadores de red
echo   [47] Reiniciar adaptadores de red
echo   [50] Generar reporte rapido de red
echo.
echo ============================================================
echo   AREA REPARACION
echo ============================================================
echo   [7]  Reparar archivos del sistema - SFC
echo   [8]  Reparar imagen de Windows - DISM
echo   [27] Comprobar disco con CHKDSK
echo   [28] Ver estado SMART del disco
echo.
echo ============================================================
echo   AREA SEGURIDAD
echo ============================================================
echo   [21] Activar escritorio remoto
echo   [22] Desactivar escritorio remoto
echo   [29] Ver estado de Firewall
echo   [30] Activar Firewall
echo   [31] Desactivar Firewall
echo   [32] Abrir Windows Defender
echo   [33] Ejecutar escaneo rapido Defender
echo   [49] Abrir firewall avanzado
echo.
echo ============================================================
echo   AREA ADMINISTRACION
echo ============================================================
echo   [17] Ver programas instalados
echo   [18] Ver procesos activos
echo   [19] Matar proceso por nombre
echo   [20] Ver servicios activos
echo   [23] Ver usuarios locales
echo   [24] Crear usuario local
echo   [25] Cambiar password de usuario
echo   [26] Ver discos y particiones
echo   [34] Ver programas de inicio
echo   [35] Reiniciar Explorer
echo   [36] Reiniciar cola de impresion
echo   [48] Abrir administrador de credenciales
echo.
echo ============================================================
echo   AREA ENERGIA
echo ============================================================
echo   [5]  Activar plan de energia Alto rendimiento
echo   [6]  Desactivar hibernacion
echo.
echo ============================================================
echo   AREA BACKUP
echo ============================================================
echo   [39] Backup basico de usuario
echo.
echo ============================================================
echo   AREA HERRAMIENTAS
echo ============================================================
echo   [12] Abrir herramientas utiles
echo.
echo ============================================================
echo   AREA ENERGIA / SESION
echo ============================================================
echo   [40] Apagar equipo
echo   [41] Reiniciar equipo
echo.
echo   [0]  Salir
echo.
echo ============================================================
set /p option=Selecciona una opcion: 

if "%option%"=="1" goto INFO_SISTEMA
if "%option%"=="2" goto LIMPIAR_TEMP
if "%option%"=="3" goto DNS
if "%option%"=="4" goto RED_RESET
if "%option%"=="5" goto ENERGIA
if "%option%"=="6" goto HIBERNACION
if "%option%"=="7" goto SFC
if "%option%"=="8" goto DISM
if "%option%"=="9" goto OCULTOS
if "%option%"=="10" goto RESTAURACION
if "%option%"=="11" goto ESTADO_RED
if "%option%"=="12" goto HERRAMIENTAS
if "%option%"=="13" goto DIAGNOSTICO_COMPLETO
if "%option%"=="14" goto RED_AVANZADA
if "%option%"=="15" goto PAPELERA
if "%option%"=="16" goto WINDOWS_UPDATE_CACHE
if "%option%"=="17" goto PROGRAMAS_INSTALADOS
if "%option%"=="18" goto PROCESOS
if "%option%"=="19" goto MATAR_PROCESO
if "%option%"=="20" goto SERVICIOS
if "%option%"=="21" goto RDP_ON
if "%option%"=="22" goto RDP_OFF
if "%option%"=="23" goto USUARIOS
if "%option%"=="24" goto CREAR_USUARIO
if "%option%"=="25" goto CAMBIAR_PASSWORD
if "%option%"=="26" goto DISCOS
if "%option%"=="27" goto CHKDSK
if "%option%"=="28" goto SMART
if "%option%"=="29" goto FIREWALL_STATUS
if "%option%"=="30" goto FIREWALL_ON
if "%option%"=="31" goto FIREWALL_OFF
if "%option%"=="32" goto DEFENDER
if "%option%"=="33" goto DEFENDER_SCAN
if "%option%"=="34" goto INICIO
if "%option%"=="35" goto REINICIAR_EXPLORER
if "%option%"=="36" goto COLA_IMPRESION
if "%option%"=="37" goto REPORTE
if "%option%"=="38" goto CARPETA_TECNICA
if "%option%"=="39" goto BACKUP_USUARIO
if "%option%"=="40" goto APAGAR
if "%option%"=="41" goto REINICIAR
if "%option%"=="42" goto ACTUALIZACIONES_INSTALADAS
if "%option%"=="43" goto WINDOWS_UPDATE_CONFIG
if "%option%"=="44" goto IP_RENEW_FULL
if "%option%"=="45" goto PUERTOS_ACTIVOS
if "%option%"=="46" goto ADAPTADORES_RED
if "%option%"=="47" goto REINICIAR_ADAPTADORES
if "%option%"=="48" goto CREDENCIALES
if "%option%"=="49" goto FIREWALL_AVANZADO
if "%option%"=="50" goto REPORTE_RED
if "%option%"=="0" goto SALIR

echo.
echo Opcion invalida.
pause
goto MENU


:: ============================================================
:: AREA GLOBAL · FUNCION LOG
:: ============================================================
:: Registra acciones importantes en:
:: C:\ZERNYX_TOOLKIT\logs\toolkit.log
:: ============================================================

:LOG
echo [%date% %time%] %~1 >> "%LOG_FILE%"
exit /b


:: ============================================================
:: AREA SISTEMA · INFORMACION DEL SISTEMA
:: ============================================================
:: Sirve para ver datos generales del equipo:
:: usuario, hostname, version de Windows, fabricante, modelo,
:: memoria, procesador y discos.
:: ============================================================

:INFO_SISTEMA
cls
echo ============================================================
echo   AREA SISTEMA · INFORMACION DEL SISTEMA
echo ============================================================
echo.

call :LOG "Consulta de informacion del sistema"

echo Usuario actual:
whoami
echo.

echo Nombre del equipo:
hostname
echo.

echo Version de Windows:
ver
echo.

echo Informacion general:
systeminfo | findstr /C:"OS Name" /C:"OS Version" /C:"System Manufacturer" /C:"System Model" /C:"System Type" /C:"Total Physical Memory"
echo.

echo Procesador:
wmic cpu get name
echo.

echo Disco:
wmic logicaldisk get name,size,freespace
echo.

pause
goto MENU


:: ============================================================
:: AREA LIMPIEZA · LIMPIEZA DE ARCHIVOS TEMPORALES
:: ============================================================
:: Sirve para liberar espacio eliminando archivos temporales
:: del usuario, temporales de Windows y archivos Prefetch.
:: ============================================================

:LIMPIAR_TEMP
cls
echo ============================================================
echo   AREA LIMPIEZA · LIMPIEZA DE ARCHIVOS TEMPORALES
echo ============================================================
echo.

call :LOG "Inicio limpieza de temporales"

echo Limpiando TEMP del usuario...
del /s /f /q "%temp%\*" >nul 2>&1
for /d %%x in ("%temp%\*") do rd /s /q "%%x" >nul 2>&1

echo Limpiando TEMP de Windows...
del /s /f /q "C:\Windows\Temp\*" >nul 2>&1
for /d %%x in ("C:\Windows\Temp\*") do rd /s /q "%%x" >nul 2>&1

echo Limpiando Prefetch...
del /s /f /q "C:\Windows\Prefetch\*" >nul 2>&1

echo.
echo Limpieza finalizada correctamente.
call :LOG "Limpieza de temporales finalizada"
pause
goto MENU


:: ============================================================
:: AREA RED · LIMPIAR CACHE DNS
:: ============================================================
:: Sirve para solucionar problemas de resolucion de nombres,
:: navegacion o accesos a dominios que quedaron cacheados.
:: ============================================================

:DNS
cls
echo ============================================================
echo   AREA RED · LIMPIEZA DE CACHE DNS
echo ============================================================
echo.

call :LOG "Limpieza de cache DNS"
ipconfig /flushdns

echo.
echo Cache DNS limpiada correctamente.
pause
goto MENU


:: ============================================================
:: AREA RED · REINICIAR CONFIGURACION DE RED
:: ============================================================
:: Sirve para liberar IP, renovar IP, limpiar DNS y resetear
:: Winsock/TCP-IP. Util para fallas de conectividad.
:: ============================================================

:RED_RESET
cls
echo ============================================================
echo   AREA RED · REINICIO DE CONFIGURACION DE RED
echo ============================================================
echo.
echo ATENCION:
echo Esta opcion reinicia Winsock, TCP/IP y libera/renueva IP.
echo Puede requerir reiniciar Windows.
echo.
set /p confirmar=Continuar? S/N: 

if /i not "%confirmar%"=="S" goto MENU

call :LOG "Inicio reset de red"

echo.
echo Liberando IP...
ipconfig /release

echo.
echo Renovando IP...
ipconfig /renew

echo.
echo Limpiando DNS...
ipconfig /flushdns

echo.
echo Reiniciando Winsock...
netsh winsock reset

echo.
echo Reiniciando TCP/IP...
netsh int ip reset

echo.
echo Proceso terminado.
echo Se recomienda reiniciar el equipo.

call :LOG "Reset de red finalizado"
pause
goto MENU


:: ============================================================
:: AREA ENERGIA · PLAN ALTO RENDIMIENTO
:: ============================================================
:: Sirve para activar el plan de energia de alto rendimiento.
:: Util en equipos tecnicos, notebooks de trabajo o PCs lentas.
:: ============================================================

:ENERGIA
cls
echo ============================================================
echo   AREA ENERGIA · PLAN ALTO RENDIMIENTO
echo ============================================================
echo.

call :LOG "Cambio de plan de energia a alto rendimiento"

echo Activando plan Alto rendimiento...
powercfg /setactive SCHEME_MIN

echo.
echo Plan de energia configurado en Alto rendimiento.
pause
goto MENU


:: ============================================================
:: AREA ENERGIA · DESACTIVAR HIBERNACION
:: ============================================================
:: Sirve para desactivar hibernacion y liberar espacio ocupado
:: por el archivo hiberfil.sys.
:: ============================================================

:HIBERNACION
cls
echo ============================================================
echo   AREA ENERGIA · DESACTIVAR HIBERNACION
echo ============================================================
echo.
echo Esta opcion desactiva la hibernacion y elimina hiberfil.sys.
echo Puede liberar espacio en disco.
echo.
set /p confirmar=Continuar? S/N: 

if /i not "%confirmar%"=="S" goto MENU

call :LOG "Desactivar hibernacion"

powercfg /hibernate off

echo.
echo Hibernacion desactivada correctamente.
pause
goto MENU


:: ============================================================
:: AREA REPARACION · SFC
:: ============================================================
:: Sirve para reparar archivos protegidos del sistema Windows.
:: Comando utilizado: sfc /scannow
:: ============================================================

:SFC
cls
echo ============================================================
echo   AREA REPARACION · SFC
echo ============================================================
echo.

call :LOG "Inicio SFC"

echo Ejecutando:
echo sfc /scannow
echo.
echo Este proceso puede demorar varios minutos.
echo.

sfc /scannow

echo.
echo Proceso SFC finalizado.
call :LOG "SFC finalizado"
pause
goto MENU


:: ============================================================
:: AREA REPARACION · DISM
:: ============================================================
:: Sirve para reparar la imagen de Windows cuando el sistema
:: presenta errores de componentes o corrupcion.
:: ============================================================

:DISM
cls
echo ============================================================
echo   AREA REPARACION · DISM RESTOREHEALTH
echo ============================================================
echo.

call :LOG "Inicio DISM RestoreHealth"

echo Ejecutando DISM RestoreHealth...
echo Este proceso puede demorar varios minutos.
echo.

DISM /Online /Cleanup-Image /RestoreHealth

echo.
echo Proceso DISM finalizado.
call :LOG "DISM finalizado"
pause
goto MENU


:: ============================================================
:: AREA SISTEMA · EXPLORADOR DE ARCHIVOS
:: ============================================================
:: Sirve para mostrar archivos ocultos, extensiones y archivos
:: protegidos del sistema operativo.
:: ============================================================

:OCULTOS
cls
echo ============================================================
echo   AREA SISTEMA · CONFIGURAR EXPLORADOR
echo ============================================================
echo.

call :LOG "Configuracion de Explorer: ocultos y extensiones"

echo Mostrando archivos ocultos...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v Hidden /t REG_DWORD /d 1 /f >nul

echo Mostrando extensiones de archivos...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v HideFileExt /t REG_DWORD /d 0 /f >nul

echo Mostrando archivos protegidos del sistema operativo...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ShowSuperHidden /t REG_DWORD /d 1 /f >nul

echo Reiniciando Explorador de Windows...
taskkill /f /im explorer.exe >nul 2>&1
start explorer.exe

echo.
echo Configuracion aplicada correctamente.
pause
goto MENU


:: ============================================================
:: AREA SISTEMA · PUNTO DE RESTAURACION
:: ============================================================
:: Sirve para crear un punto de restauracion antes de aplicar
:: cambios importantes sobre Windows.
:: ============================================================

:RESTAURACION
cls
echo ============================================================
echo   AREA SISTEMA · CREAR PUNTO DE RESTAURACION
echo ============================================================
echo.

call :LOG "Creacion de punto de restauracion"

echo Creando punto de restauracion...
echo.

powershell -NoProfile -ExecutionPolicy Bypass -Command "Checkpoint-Computer -Description 'ZERNYX Toolkit - Punto previo a configuracion' -RestorePointType 'MODIFY_SETTINGS'"

echo.
echo Si no hubo errores, el punto de restauracion fue creado.
echo Nota: Windows puede limitar la creacion frecuente de puntos.
pause
goto MENU


:: ============================================================
:: AREA RED · ESTADO DE RED
:: ============================================================
:: Sirve para ver IP, DNS, adaptadores y realizar pruebas
:: basicas de conectividad.
:: ============================================================

:ESTADO_RED
cls
echo ============================================================
echo   AREA RED · ESTADO DE RED
echo ============================================================
echo.

call :LOG "Consulta de estado de red"

echo Configuracion IP:
ipconfig /all

echo.
echo Probando conexion a Google DNS:
ping 8.8.8.8 -n 4

echo.
echo Probando resolucion DNS:
ping google.com -n 4

echo.
pause
goto MENU


:: ============================================================
:: AREA HERRAMIENTAS · ACCESOS RAPIDOS
:: ============================================================
:: Sirve para abrir herramientas administrativas de Windows
:: sin buscarlas manualmente.
:: ============================================================

:HERRAMIENTAS
cls
echo ============================================================
echo   AREA HERRAMIENTAS · UTILIDADES DE WINDOWS
echo ============================================================
echo.
echo   [1] Administrador de dispositivos
echo   [2] Servicios
echo   [3] Programas y caracteristicas
echo   [4] Configuracion de red
echo   [5] Administrador de tareas
echo   [6] Visor de eventos
echo   [7] Administrador de discos
echo   [8] Administracion de equipos
echo   [9] Politicas locales
echo   [10] Editor de registro
echo.
echo   [0] Volver
echo.
set /p tool=Selecciona una herramienta: 

if "%tool%"=="1" start devmgmt.msc
if "%tool%"=="2" start services.msc
if "%tool%"=="3" start appwiz.cpl
if "%tool%"=="4" start ncpa.cpl
if "%tool%"=="5" start taskmgr
if "%tool%"=="6" start eventvwr.msc
if "%tool%"=="7" start diskmgmt.msc
if "%tool%"=="8" start compmgmt.msc
if "%tool%"=="9" start secpol.msc
if "%tool%"=="10" start regedit
if "%tool%"=="0" goto MENU

pause
goto HERRAMIENTAS


:: ============================================================
:: AREA SISTEMA · DIAGNOSTICO COMPLETO
:: ============================================================
:: Sirve para obtener una revision general en pantalla:
:: sistema, red, procesos y servicios.
:: ============================================================

:DIAGNOSTICO_COMPLETO
cls
echo ============================================================
echo   AREA SISTEMA · DIAGNOSTICO COMPLETO
echo ============================================================
echo.

call :LOG "Inicio diagnostico completo"

echo Usuario:
whoami
echo.

echo Equipo:
hostname
echo.

echo Windows:
ver
echo.

echo Informacion del sistema:
systeminfo
echo.

echo Estado de red:
ipconfig /all
echo.

echo Procesos activos:
tasklist
echo.

echo Servicios activos:
net start
echo.

echo Diagnostico finalizado.
call :LOG "Diagnostico completo finalizado"
pause
goto MENU


:: ============================================================
:: AREA RED · REPARACION AVANZADA
:: ============================================================
:: Sirve para resetear parametros avanzados de red.
:: Incluye DNS, Winsock, TCP/IP y proxy WinHTTP.
:: ============================================================

:RED_AVANZADA
cls
echo ============================================================
echo   AREA RED · REPARACION AVANZADA
echo ============================================================
echo.
echo ATENCION:
echo Se reiniciaran parametros de red, Winsock, TCP/IP y DNS.
echo Puede requerir reiniciar Windows.
echo.
set /p confirmar=Continuar? S/N: 

if /i not "%confirmar%"=="S" goto MENU

call :LOG "Inicio reparacion avanzada de red"

echo Liberando IP...
ipconfig /release

echo Renovando IP...
ipconfig /renew

echo Limpiando DNS...
ipconfig /flushdns

echo Registrando DNS...
ipconfig /registerdns

echo Reseteando Winsock...
netsh winsock reset

echo Reseteando TCP/IP...
netsh int ip reset

echo Reseteando proxy WinHTTP...
netsh winhttp reset proxy

echo.
echo Reparacion avanzada finalizada.
echo Se recomienda reiniciar el equipo.
call :LOG "Reparacion avanzada de red finalizada"
pause
goto MENU


:: ============================================================
:: AREA LIMPIEZA · VACIAR PAPELERA
:: ============================================================
:: Sirve para vaciar la papelera de reciclaje del equipo.
:: ============================================================

:PAPELERA
cls
echo ============================================================
echo   AREA LIMPIEZA · VACIAR PAPELERA
echo ============================================================
echo.
set /p confirmar=Vaciar papelera? S/N: 

if /i not "%confirmar%"=="S" goto MENU

call :LOG "Vaciar papelera"

powershell -NoProfile -ExecutionPolicy Bypass -Command "Clear-RecycleBin -Force"

echo.
echo Papelera vaciada correctamente.
pause
goto MENU


:: ============================================================
:: AREA LIMPIEZA · CACHE DE WINDOWS UPDATE
:: ============================================================
:: Sirve para limpiar archivos temporales de Windows Update.
:: Util cuando las actualizaciones fallan o quedan trabadas.
:: ============================================================

:WINDOWS_UPDATE_CACHE
cls
echo ============================================================
echo   AREA LIMPIEZA · CACHE WINDOWS UPDATE
echo ============================================================
echo.
echo ATENCION:
echo Se detendran servicios de Windows Update temporalmente.
echo.
set /p confirmar=Continuar? S/N: 

if /i not "%confirmar%"=="S" goto MENU

call :LOG "Inicio limpieza cache Windows Update"

echo Deteniendo servicios...
net stop wuauserv
net stop bits
net stop cryptsvc

echo Limpiando SoftwareDistribution...
ren C:\Windows\SoftwareDistribution SoftwareDistribution.old >nul 2>&1

echo Limpiando catroot2...
ren C:\Windows\System32\catroot2 catroot2.old >nul 2>&1

echo Iniciando servicios...
net start cryptsvc
net start bits
net start wuauserv

echo.
echo Cache de Windows Update limpiada.
call :LOG "Cache Windows Update limpiada"
pause
goto MENU


:: ============================================================
:: AREA ADMINISTRACION · PROGRAMAS INSTALADOS
:: ============================================================
:: Sirve para listar programas instalados en el equipo.
:: ============================================================

:PROGRAMAS_INSTALADOS
cls
echo ============================================================
echo   AREA ADMINISTRACION · PROGRAMAS INSTALADOS
echo ============================================================
echo.

call :LOG "Consulta programas instalados"

wmic product get name,version

echo.
pause
goto MENU


:: ============================================================
:: AREA ADMINISTRACION · PROCESOS ACTIVOS
:: ============================================================
:: Sirve para ver procesos activos usando tasklist.
:: ============================================================

:PROCESOS
cls
echo ============================================================
echo   AREA ADMINISTRACION · PROCESOS ACTIVOS
echo ============================================================
echo.

call :LOG "Consulta procesos activos"

tasklist

echo.
pause
goto MENU


:: ============================================================
:: AREA ADMINISTRACION · MATAR PROCESO
:: ============================================================
:: Sirve para finalizar un proceso por nombre.
:: Ejemplo: chrome.exe, notepad.exe, explorer.exe
:: ============================================================

:MATAR_PROCESO
cls
echo ============================================================
echo   AREA ADMINISTRACION · FINALIZAR PROCESO
echo ============================================================
echo.
echo Ejemplo:
echo chrome.exe
echo notepad.exe
echo.
set /p proceso=Nombre del proceso a finalizar: 

if "%proceso%"=="" goto MENU

echo.
set /p confirmar=Finalizar "%proceso%"? S/N: 

if /i not "%confirmar%"=="S" goto MENU

call :LOG "Finalizar proceso: %proceso%"

taskkill /f /im "%proceso%"

echo.
pause
goto MENU


:: ============================================================
:: AREA ADMINISTRACION · SERVICIOS ACTIVOS
:: ============================================================
:: Sirve para listar servicios actualmente iniciados.
:: ============================================================

:SERVICIOS
cls
echo ============================================================
echo   AREA ADMINISTRACION · SERVICIOS ACTIVOS
echo ============================================================
echo.

call :LOG "Consulta servicios activos"

net start

echo.
pause
goto MENU


:: ============================================================
:: AREA SEGURIDAD · ACTIVAR ESCRITORIO REMOTO
:: ============================================================
:: Sirve para permitir conexiones RDP al equipo.
:: Tambien habilita reglas de firewall correspondientes.
:: ============================================================

:RDP_ON
cls
echo ============================================================
echo   AREA SEGURIDAD · ACTIVAR ESCRITORIO REMOTO
echo ============================================================
echo.
set /p confirmar=Activar Escritorio Remoto? S/N: 

if /i not "%confirmar%"=="S" goto MENU

call :LOG "Activar Escritorio Remoto"

reg add "HKLM\SYSTEM\CurrentControlSet\Control\Terminal Server" /v fDenyTSConnections /t REG_DWORD /d 0 /f
netsh advfirewall firewall set rule group="remote desktop" new enable=Yes

echo.
echo Escritorio Remoto activado.
pause
goto MENU


:: ============================================================
:: AREA SEGURIDAD · DESACTIVAR ESCRITORIO REMOTO
:: ============================================================
:: Sirve para bloquear conexiones RDP al equipo.
:: ============================================================

:RDP_OFF
cls
echo ============================================================
echo   AREA SEGURIDAD · DESACTIVAR ESCRITORIO REMOTO
echo ============================================================
echo.
set /p confirmar=Desactivar Escritorio Remoto? S/N: 

if /i not "%confirmar%"=="S" goto MENU

call :LOG "Desactivar Escritorio Remoto"

reg add "HKLM\SYSTEM\CurrentControlSet\Control\Terminal Server" /v fDenyTSConnections /t REG_DWORD /d 1 /f
netsh advfirewall firewall set rule group="remote desktop" new enable=No

echo.
echo Escritorio Remoto desactivado.
pause
goto MENU


:: ============================================================
:: AREA ADMINISTRACION · USUARIOS LOCALES
:: ============================================================
:: Sirve para listar usuarios locales del equipo.
:: ============================================================

:USUARIOS
cls
echo ============================================================
echo   AREA ADMINISTRACION · USUARIOS LOCALES
echo ============================================================
echo.

call :LOG "Consulta usuarios locales"

net user

echo.
pause
goto MENU


:: ============================================================
:: AREA ADMINISTRACION · CREAR USUARIO LOCAL
:: ============================================================
:: Sirve para crear un usuario local comun o administrador.
:: ============================================================

:CREAR_USUARIO
cls
echo ============================================================
echo   AREA ADMINISTRACION · CREAR USUARIO LOCAL
echo ============================================================
echo.

set /p nuevo_usuario=Nombre del usuario: 
if "%nuevo_usuario%"=="" goto MENU

set /p nuevo_password=Password del usuario: 
if "%nuevo_password%"=="" goto MENU

echo.
echo Tipo de usuario:
echo [1] Usuario comun
echo [2] Administrador local
echo.
set /p tipo_usuario=Selecciona tipo: 

call :LOG "Crear usuario local: %nuevo_usuario%"

net user "%nuevo_usuario%" "%nuevo_password%" /add

if "%tipo_usuario%"=="2" (
    net localgroup Administradores "%nuevo_usuario%" /add
)

echo.
echo Usuario creado correctamente.
pause
goto MENU


:: ============================================================
:: AREA ADMINISTRACION · CAMBIAR PASSWORD
:: ============================================================
:: Sirve para cambiar la password de un usuario local.
:: ============================================================

:CAMBIAR_PASSWORD
cls
echo ============================================================
echo   AREA ADMINISTRACION · CAMBIAR PASSWORD
echo ============================================================
echo.

set /p usuario_pass=Nombre del usuario: 
if "%usuario_pass%"=="" goto MENU

set /p nueva_pass=Nueva password: 
if "%nueva_pass%"=="" goto MENU

call :LOG "Cambio password usuario: %usuario_pass%"

net user "%usuario_pass%" "%nueva_pass%"

echo.
echo Password actualizada.
pause
goto MENU


:: ============================================================
:: AREA ADMINISTRACION · DISCOS Y PARTICIONES
:: ============================================================
:: Sirve para listar unidades logicas y discos fisicos.
:: ============================================================

:DISCOS
cls
echo ============================================================
echo   AREA ADMINISTRACION · DISCOS Y PARTICIONES
echo ============================================================
echo.

call :LOG "Consulta discos y particiones"

echo Unidades logicas:
wmic logicaldisk get caption,description,filesystem,size,freespace
echo.

echo Discos fisicos:
wmic diskdrive get model,size,status
echo.

pause
goto MENU


:: ============================================================
:: AREA REPARACION · CHKDSK
:: ============================================================
:: Sirve para comprobar errores en una unidad.
:: Ejemplo de unidad: C: o D:
:: ============================================================

:CHKDSK
cls
echo ============================================================
echo   AREA REPARACION · CHKDSK
echo ============================================================
echo.
echo Ejemplo de unidad:
echo C:
echo D:
echo.
set /p unidad=Unidad a comprobar: 

if "%unidad%"=="" goto MENU

echo.
echo Ejecutando CHKDSK sobre %unidad%
echo.

call :LOG "CHKDSK sobre unidad: %unidad%"

chkdsk %unidad%

echo.
pause
goto MENU


:: ============================================================
:: AREA REPARACION · ESTADO SMART
:: ============================================================
:: Sirve para ver estado basico SMART de discos.
:: ============================================================

:SMART
cls
echo ============================================================
echo   AREA REPARACION · ESTADO SMART DEL DISCO
echo ============================================================
echo.

call :LOG "Consulta estado SMART"

wmic diskdrive get model,status

echo.
pause
goto MENU


:: ============================================================
:: AREA SEGURIDAD · ESTADO FIREWALL
:: ============================================================
:: Sirve para consultar configuracion actual del firewall.
:: ============================================================

:FIREWALL_STATUS
cls
echo ============================================================
echo   AREA SEGURIDAD · ESTADO DE FIREWALL
echo ============================================================
echo.

call :LOG "Consulta estado firewall"

netsh advfirewall show allprofiles

echo.
pause
goto MENU


:: ============================================================
:: AREA SEGURIDAD · ACTIVAR FIREWALL
:: ============================================================
:: Sirve para activar Firewall en todos los perfiles.
:: ============================================================

:FIREWALL_ON
cls
echo ============================================================
echo   AREA SEGURIDAD · ACTIVAR FIREWALL
echo ============================================================
echo.

call :LOG "Activar firewall"

netsh advfirewall set allprofiles state on

echo.
echo Firewall activado.
pause
goto MENU


:: ============================================================
:: AREA SEGURIDAD · DESACTIVAR FIREWALL
:: ============================================================
:: Sirve para desactivar Firewall.
:: Accion sensible. Se pide confirmacion.
:: ============================================================

:FIREWALL_OFF
cls
echo ============================================================
echo   AREA SEGURIDAD · DESACTIVAR FIREWALL
echo ============================================================
echo.
echo ATENCION:
echo Desactivar el firewall reduce la seguridad del equipo.
echo.
set /p confirmar=Desactivar firewall? S/N: 

if /i not "%confirmar%"=="S" goto MENU

call :LOG "Desactivar firewall"

netsh advfirewall set allprofiles state off

echo.
echo Firewall desactivado.
pause
goto MENU


:: ============================================================
:: AREA SEGURIDAD · WINDOWS DEFENDER
:: ============================================================
:: Sirve para abrir la aplicacion Seguridad de Windows.
:: ============================================================

:DEFENDER
cls
echo ============================================================
echo   AREA SEGURIDAD · WINDOWS DEFENDER
echo ============================================================
echo.

call :LOG "Abrir Windows Defender"

start windowsdefender:

echo.
goto MENU


:: ============================================================
:: AREA SEGURIDAD · ESCANEO RAPIDO DEFENDER
:: ============================================================
:: Sirve para iniciar un escaneo rapido con Microsoft Defender.
:: ============================================================

:DEFENDER_SCAN
cls
echo ============================================================
echo   AREA SEGURIDAD · ESCANEO RAPIDO WINDOWS DEFENDER
echo ============================================================
echo.

call :LOG "Inicio escaneo rapido Defender"

powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-MpScan -ScanType QuickScan"

echo.
echo Escaneo rapido iniciado/finalizado segun estado de Defender.
pause
goto MENU


:: ============================================================
:: AREA ADMINISTRACION · PROGRAMAS DE INICIO
:: ============================================================
:: Sirve para ver programas configurados al inicio desde registro.
:: ============================================================

:INICIO
cls
echo ============================================================
echo   AREA ADMINISTRACION · PROGRAMAS DE INICIO
echo ============================================================
echo.

call :LOG "Consulta programas de inicio"

echo Inicio desde HKCU:
reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Run"
echo.

echo Inicio desde HKLM:
reg query "HKLM\Software\Microsoft\Windows\CurrentVersion\Run"
echo.

pause
goto MENU


:: ============================================================
:: AREA ADMINISTRACION · REINICIAR EXPLORER
:: ============================================================
:: Sirve para reiniciar el proceso explorer.exe.
:: Util cuando se traba la barra de tareas o escritorio.
:: ============================================================

:REINICIAR_EXPLORER
cls
echo ============================================================
echo   AREA ADMINISTRACION · REINICIAR EXPLORER
echo ============================================================
echo.

call :LOG "Reiniciar explorer"

taskkill /f /im explorer.exe >nul 2>&1
start explorer.exe

echo.
echo Explorer reiniciado.
pause
goto MENU


:: ============================================================
:: AREA ADMINISTRACION · COLA DE IMPRESION
:: ============================================================
:: Sirve para reiniciar el servicio de impresion.
:: Util cuando impresoras quedan trabadas.
:: ============================================================

:COLA_IMPRESION
cls
echo ============================================================
echo   AREA ADMINISTRACION · REINICIAR COLA DE IMPRESION
echo ============================================================
echo.

call :LOG "Reiniciar cola de impresion"

net stop spooler
net start spooler

echo.
echo Cola de impresion reiniciada.
pause
goto MENU


:: ============================================================
:: AREA SISTEMA · REPORTE DEL SISTEMA
:: ============================================================
:: Sirve para exportar un reporte tecnico en TXT.
:: Se guarda en C:\ZERNYX_TOOLKIT\reportes
:: ============================================================

:REPORTE
cls
echo ============================================================
echo   AREA SISTEMA · EXPORTAR REPORTE DEL SISTEMA
echo ============================================================
echo.

set "REPORT_FILE=%REPORT_DIR%\reporte_sistema_%date:/=-%_%time::=-%.txt"
set "REPORT_FILE=%REPORT_FILE: =_%"

call :LOG "Exportar reporte sistema: %REPORT_FILE%"

echo Generando reporte...
echo.

echo ============================================================ > "%REPORT_FILE%"
echo REPORTE DEL SISTEMA - ZERNYX WINDOWS TOOLKIT >> "%REPORT_FILE%"
echo Creado por: %AUTHOR_NAME% >> "%REPORT_FILE%"
echo Fecha: %date% %time% >> "%REPORT_FILE%"
echo ============================================================ >> "%REPORT_FILE%"
echo. >> "%REPORT_FILE%"

echo USUARIO >> "%REPORT_FILE%"
whoami >> "%REPORT_FILE%"
echo. >> "%REPORT_FILE%"

echo EQUIPO >> "%REPORT_FILE%"
hostname >> "%REPORT_FILE%"
echo. >> "%REPORT_FILE%"

echo VERSION WINDOWS >> "%REPORT_FILE%"
ver >> "%REPORT_FILE%"
echo. >> "%REPORT_FILE%"

echo SYSTEMINFO >> "%REPORT_FILE%"
systeminfo >> "%REPORT_FILE%"
echo. >> "%REPORT_FILE%"

echo RED >> "%REPORT_FILE%"
ipconfig /all >> "%REPORT_FILE%"
echo. >> "%REPORT_FILE%"

echo DISCOS >> "%REPORT_FILE%"
wmic logicaldisk get caption,description,filesystem,size,freespace >> "%REPORT_FILE%"
echo. >> "%REPORT_FILE%"

echo PROCESOS >> "%REPORT_FILE%"
tasklist >> "%REPORT_FILE%"
echo. >> "%REPORT_FILE%"

echo SERVICIOS >> "%REPORT_FILE%"
net start >> "%REPORT_FILE%"

echo.
echo Reporte generado:
echo %REPORT_FILE%
echo.
pause
goto MENU


:: ============================================================
:: AREA SISTEMA · CARPETA TECNICA
:: ============================================================
:: Sirve para crear estructura local de trabajo tecnico.
:: ============================================================

:CARPETA_TECNICA
cls
echo ============================================================
echo   AREA SISTEMA · CREAR CARPETA TECNICA
echo ============================================================
echo.

call :LOG "Crear estructura tecnica en C:\ZERNYX_TOOLKIT"

if not exist "%ROOT_DIR%" mkdir "%ROOT_DIR%"
if not exist "%LOG_DIR%" mkdir "%LOG_DIR%"
if not exist "%BACKUP_DIR%" mkdir "%BACKUP_DIR%"
if not exist "%REPORT_DIR%" mkdir "%REPORT_DIR%"
if not exist "%ROOT_DIR%\drivers" mkdir "%ROOT_DIR%\drivers"
if not exist "%ROOT_DIR%\instaladores" mkdir "%ROOT_DIR%\instaladores"
if not exist "%ROOT_DIR%\scripts" mkdir "%ROOT_DIR%\scripts"
if not exist "%ROOT_DIR%\documentacion" mkdir "%ROOT_DIR%\documentacion"

echo.
echo Carpeta tecnica creada en:
echo %ROOT_DIR%
echo.
pause
goto MENU


:: ============================================================
:: AREA BACKUP · BACKUP BASICO DE USUARIO
:: ============================================================
:: Sirve para copiar Escritorio, Documentos y Descargas.
:: No reemplaza una estrategia profesional de backup.
:: ============================================================

:BACKUP_USUARIO
cls
echo ============================================================
echo   AREA BACKUP · BACKUP BASICO DE USUARIO
echo ============================================================
echo.
echo Se copiara:
echo - Escritorio
echo - Documentos
echo - Descargas
echo.
echo Destino:
echo %BACKUP_DIR%
echo.
set /p confirmar=Continuar? S/N: 

if /i not "%confirmar%"=="S" goto MENU

set "USER_BACKUP=%BACKUP_DIR%\backup_%USERNAME%_%date:/=-%_%time::=-%"
set "USER_BACKUP=%USER_BACKUP: =_%"

call :LOG "Inicio backup usuario: %USER_BACKUP%"

mkdir "%USER_BACKUP%" >nul 2>&1

echo Copiando Escritorio...
robocopy "%USERPROFILE%\Desktop" "%USER_BACKUP%\Desktop" /E /R:1 /W:1

echo Copiando Documentos...
robocopy "%USERPROFILE%\Documents" "%USER_BACKUP%\Documents" /E /R:1 /W:1

echo Copiando Descargas...
robocopy "%USERPROFILE%\Downloads" "%USER_BACKUP%\Downloads" /E /R:1 /W:1

echo.
echo Backup finalizado en:
echo %USER_BACKUP%
echo.
call :LOG "Backup usuario finalizado"
pause
goto MENU


:: ============================================================
:: AREA ENERGIA / SESION · APAGAR EQUIPO
:: ============================================================
:: Sirve para apagar Windows con cuenta regresiva.
:: ============================================================

:APAGAR
cls
echo ============================================================
echo   AREA ENERGIA / SESION · APAGAR EQUIPO
echo ============================================================
echo.
set /p confirmar=Seguro que deseas apagar el equipo? S/N: 

if /i not "%confirmar%"=="S" goto MENU

call :LOG "Apagado solicitado"

shutdown /s /t 10 /c "Apagado iniciado por ZERNYX Windows Toolkit"
exit /b


:: ============================================================
:: AREA ENERGIA / SESION · REINICIAR EQUIPO
:: ============================================================
:: Sirve para reiniciar Windows con cuenta regresiva.
:: ============================================================

:REINICIAR
cls
echo ============================================================
echo   AREA ENERGIA / SESION · REINICIAR EQUIPO
echo ============================================================
echo.
set /p confirmar=Seguro que deseas reiniciar el equipo? S/N: 

if /i not "%confirmar%"=="S" goto MENU

call :LOG "Reinicio solicitado"

shutdown /r /t 10 /c "Reinicio iniciado por ZERNYX Windows Toolkit"
exit /b


:: ============================================================
:: AREA SISTEMA · ACTUALIZACIONES INSTALADAS
:: ============================================================
:: Sirve para listar hotfixes y actualizaciones instaladas.
:: ============================================================

:ACTUALIZACIONES_INSTALADAS
cls
echo ============================================================
echo   AREA SISTEMA · ACTUALIZACIONES INSTALADAS
echo ============================================================
echo.

call :LOG "Consulta actualizaciones instaladas"

wmic qfe get HotFixID,InstalledOn,Description

echo.
pause
goto MENU


:: ============================================================
:: AREA SISTEMA · WINDOWS UPDATE CONFIG
:: ============================================================
:: Sirve para abrir la configuracion de Windows Update.
:: ============================================================

:WINDOWS_UPDATE_CONFIG
cls
echo ============================================================
echo   AREA SISTEMA · WINDOWS UPDATE
echo ============================================================
echo.

call :LOG "Abrir configuracion Windows Update"

start ms-settings:windowsupdate

goto MENU


:: ============================================================
:: AREA RED · LIBERAR / RENOVAR IP / DNS
:: ============================================================
:: Sirve para renovar conectividad sin reset avanzado.
:: ============================================================

:IP_RENEW_FULL
cls
echo ============================================================
echo   AREA RED · LIBERAR IP / RENOVAR IP / LIMPIAR DNS
echo ============================================================
echo.

call :LOG "Liberar renovar IP y limpiar DNS"

echo Liberando IP...
ipconfig /release

echo Renovando IP...
ipconfig /renew

echo Limpiando DNS...
ipconfig /flushdns

echo.
echo Proceso finalizado.
pause
goto MENU


:: ============================================================
:: AREA RED · PUERTOS ACTIVOS
:: ============================================================
:: Sirve para ver conexiones y puertos activos.
:: ============================================================

:PUERTOS_ACTIVOS
cls
echo ============================================================
echo   AREA RED · PUERTOS ACTIVOS
echo ============================================================
echo.

call :LOG "Consulta puertos activos"

netstat -ano

echo.
pause
goto MENU


:: ============================================================
:: AREA RED · ADAPTADORES
:: ============================================================
:: Sirve para listar interfaces de red.
:: ============================================================

:ADAPTADORES_RED
cls
echo ============================================================
echo   AREA RED · ADAPTADORES DE RED
echo ============================================================
echo.

call :LOG "Consulta adaptadores de red"

netsh interface show interface

echo.
pause
goto MENU


:: ============================================================
:: AREA RED · REINICIAR ADAPTADORES
:: ============================================================
:: Sirve para reiniciar adaptadores activos.
:: Puede cortar la conexion temporalmente.
:: ============================================================

:REINICIAR_ADAPTADORES
cls
echo ============================================================
echo   AREA RED · REINICIAR ADAPTADORES
echo ============================================================
echo.
echo ATENCION:
echo Esta opcion deshabilita y habilita adaptadores activos.
echo Puede cortar la conexion temporalmente.
echo.
set /p confirmar=Continuar? S/N: 

if /i not "%confirmar%"=="S" goto MENU

call :LOG "Reiniciar adaptadores de red"

powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-NetAdapter | Where-Object {$_.Status -eq 'Up'} | Restart-NetAdapter -Confirm:$false"

echo.
echo Adaptadores reiniciados.
pause
goto MENU


:: ============================================================
:: AREA ADMINISTRACION · CREDENCIALES
:: ============================================================
:: Sirve para abrir el Administrador de Credenciales.
:: ============================================================

:CREDENCIALES
cls
echo ============================================================
echo   AREA ADMINISTRACION · ADMINISTRADOR DE CREDENCIALES
echo ============================================================
echo.

call :LOG "Abrir administrador de credenciales"

start control /name Microsoft.CredentialManager

goto MENU


:: ============================================================
:: AREA SEGURIDAD · FIREWALL AVANZADO
:: ============================================================
:: Sirve para abrir la consola avanzada de Firewall.
:: ============================================================

:FIREWALL_AVANZADO
cls
echo ============================================================
echo   AREA SEGURIDAD · FIREWALL AVANZADO
echo ============================================================
echo.

call :LOG "Abrir firewall avanzado"

start wf.msc

goto MENU


:: ============================================================
:: AREA RED · REPORTE RAPIDO DE RED
:: ============================================================
:: Sirve para exportar un reporte TXT con datos de red:
:: ipconfig, interfaces, DNS cache, netstat y pruebas ping.
:: ============================================================

:REPORTE_RED
cls
echo ============================================================
echo   AREA RED · GENERAR REPORTE RAPIDO DE RED
echo ============================================================
echo.

set "RED_FILE=%REPORT_DIR%\reporte_red_%date:/=-%_%time::=-%.txt"
set "RED_FILE=%RED_FILE: =_%"

call :LOG "Generar reporte de red: %RED_FILE%"

echo Generando reporte de red...
echo.

echo ============================================================ > "%RED_FILE%"
echo REPORTE DE RED - ZERNYX WINDOWS TOOLKIT >> "%RED_FILE%"
echo Creado por: %AUTHOR_NAME% >> "%RED_FILE%"
echo Fecha: %date% %time% >> "%RED_FILE%"
echo ============================================================ >> "%RED_FILE%"
echo. >> "%RED_FILE%"

echo IPCONFIG /ALL >> "%RED_FILE%"
ipconfig /all >> "%RED_FILE%"
echo. >> "%RED_FILE%"

echo ADAPTADORES >> "%RED_FILE%"
netsh interface show interface >> "%RED_FILE%"
echo. >> "%RED_FILE%"

echo DNS CACHE >> "%RED_FILE%"
ipconfig /displaydns >> "%RED_FILE%"
echo. >> "%RED_FILE%"

echo NETSTAT >> "%RED_FILE%"
netstat -ano >> "%RED_FILE%"
echo. >> "%RED_FILE%"

echo PING 8.8.8.8 >> "%RED_FILE%"
ping 8.8.8.8 -n 4 >> "%RED_FILE%"
echo. >> "%RED_FILE%"

echo PING GOOGLE.COM >> "%RED_FILE%"
ping google.com -n 4 >> "%RED_FILE%"

echo.
echo Reporte generado:
echo %RED_FILE%
echo.
pause
goto MENU


:: ============================================================
:: AREA GLOBAL · SALIR
:: ============================================================

:SALIR
cls
call :LOG "Toolkit cerrado"
echo ============================================================
echo   %TOOLKIT_NAME%
echo ============================================================
echo.
echo Creado por: %AUTHOR_NAME%
echo.
echo Consola finalizada.
echo.
pause
exit /b
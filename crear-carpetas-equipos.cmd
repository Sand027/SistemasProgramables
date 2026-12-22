@echo off
setlocal
pushd "%~dp0" || exit /b 1
set "BASE=semestres\ago-dic-2026"

call :equipo "equipo-01-cinesphere4d" "cineSphere 4D — Sistema de efectos de cine en casa" || goto :fallo
call :equipo "equipo-02-lsm" "LSM — Interpretacion en tiempo real" || goto :fallo
call :equipo "equipo-03-auraguard" "AuraGuard — Proteccion acceso ventana" || goto :fallo
call :equipo "equipo-04-masaviva" "MasaViva — Incubadora masa madre" || goto :fallo
call :equipo "equipo-05-michigate-ai" "MichiGate AI — Puerta inteligente con collar" || goto :fallo
call :equipo "equipo-06-motoSOS" "MOTO SOS — Casco de rescate inmediato" || goto :fallo
call :equipo "equipo-07-omniserve" "OMNISERVE — Estacion de bebidas" || goto :fallo
call :equipo "equipo-08-petcare" "PETCARE — Estacion alimento e hidratacion mascotas" || goto :fallo
call :equipo "equipo-09-safedrop" "SafeDrop — Buzon inteligente" || goto :fallo
call :equipo "equipo-10-smartclass" "SmartClass — Asistencia con biometricos" || goto :fallo
call :equipo "equipo-11-por-definir-h7" "Por definir — Sigueme (posible)" || goto :fallo
call :equipo "equipo-12-aurabot" "AuraBot — Monitoreo Ergonomico" || goto :fallo
call :equipo "equipo-13-bikesafe" "BikeSafe — Bici estacionamiento inteligente" || goto :fallo
call :equipo "equipo-14-ecoclasifica" "EcoClasifica — Basurero inteligente" || goto :fallo
call :equipo "equipo-15-elffactory" "ElfFactory — Villa navidena" || goto :fallo
call :equipo "equipo-16-marc5" "MARC5 — Manipulador 5 ejes" || goto :fallo
call :equipo "equipo-17-piediadiafoot" "PIE DIAFOOT — Por definir" || goto :fallo
call :equipo "equipo-18-sipme" "SIPME — Prestamo material electronico" || goto :fallo
call :equipo "equipo-19-smartlocker" "SmartLocker — Casillero caja fuerte acceso biometrico" || goto :fallo
call :equipo "equipo-20-por-definir-h10" "Por definir — Horario 10" || goto :fallo
call :equipo "equipo-21-k9rescuecam" "K9 Rescue Cam — Perchera de exploracion canina" || goto :fallo
call :equipo "equipo-22-meowguard" "MeowGuard — Control ratones cucarachas" || goto :fallo
call :equipo "equipo-23-omnidock" "OmniDock — Alcancia biometrica Discapacidad visual" || goto :fallo
call :equipo "equipo-24-pinkguard" "PinkGuard — Pulsera vision iluminacion" || goto :fallo
call :equipo "equipo-25-playbracelet" "PlayBracelet — Brazalete interactivo de rehabilitacion" || goto :fallo
call :equipo "equipo-26-tremorcontrol-ai" "TremorControl AI — Cubierto estabilizador Parkinson" || goto :fallo

echo Revisa las carpetas y los cambios con git status.
popd
exit /b 0

:equipo
set "destino=%BASE%\%~1"
for %%D in (firmware servidor interfaz hardware media docs) do (
    if not exist "%destino%\%%D\" mkdir "%destino%\%%D" || exit /b 1
)
if exist "%destino%\README.md" exit /b 0
>"%destino%\README.md" echo # %~2
exit /b %errorlevel%

:fallo
echo No se pudo preparar "%destino%".
popd
exit /b 1

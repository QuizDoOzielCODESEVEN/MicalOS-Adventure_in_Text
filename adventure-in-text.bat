@echo off
:: MicalOS App
:: Nome: Aventura das Sombras
:: Autor: MicalOS

setlocal enabledelayedexpansion

set "HP=100"
set "ATK=10"
set "GOLD=0"
set "HAS_SWORD=0"
set "HAS_KEY=0"

call :start
goto :eof

:start
cls
echo  ================================================
echo   AVENTURA DAS SOMBRAS
echo  ================================================
echo.
echo  Voce acorda em uma floresta escura.
echo  Ao redor, apenas silencio e sombras.
echo  Uma missao te aguarda...
echo.
pause >nul
goto :village

:status
echo  ------------------------------------------------
echo  HP: %HP%  ^|  ATK: %ATK%  ^|  GOLD: %GOLD%
echo  ------------------------------------------------
goto :eof

:village
cls
echo  === VILA DE PEDRA CINZA ===
echo.
call :status
echo.
echo  Voce chega a uma pequena vila.
echo  O que deseja fazer?
echo.
echo  [1] Ir a loja
echo  [2] Explorar a floresta
echo  [3] Entrar no castelo
echo  [4] Descansar (recupera HP)
echo  [5] Sair do jogo
echo.
set /p "OP= Escolha: "

if "%OP%"=="1" goto :shop
if "%OP%"=="2" goto :forest
if "%OP%"=="3" goto :castle_gate
if "%OP%"=="4" goto :rest
if "%OP%"=="5" goto :quit
goto :village

:rest
cls
echo  Voce descansa numa estalagem...
set /a "HP=HP+30"
if %HP% GTR 100 set "HP=100"
echo  HP restaurado! HP atual: %HP%
echo.
pause >nul
goto :village

:shop
cls
echo  === LOJA ===
echo.
call :status
echo.
echo  [1] Comprar Espada  (30 gold, ATK +15)
echo  [2] Comprar Pocao   (10 gold, HP  +40)
echo  [3] Comprar Chave   (20 gold)
echo  [4] Voltar
echo.
set /p "OP= Escolha: "

if "%OP%"=="1" goto :buy_sword
if "%OP%"=="2" goto :buy_potion
if "%OP%"=="3" goto :buy_key
if "%OP%"=="4" goto :village
goto :shop

:buy_sword
if %HAS_SWORD%==1 ( echo  Voce ja tem uma espada! & pause >nul & goto :shop )
if %GOLD% LSS 30  ( echo  Gold insuficiente! & pause >nul & goto :shop )
set /a "GOLD=GOLD-30"
set /a "ATK=ATK+15"
set "HAS_SWORD=1"
echo  Espada comprada! ATK agora e %ATK%.
pause >nul
goto :shop

:buy_potion
if %GOLD% LSS 10 ( echo  Gold insuficiente! & pause >nul & goto :shop )
set /a "GOLD=GOLD-10"
set /a "HP=HP+40"
if %HP% GTR 100 set "HP=100"
echo  Pocao usada! HP agora e %HP%.
pause >nul
goto :shop

:buy_key
if %HAS_KEY%==1 ( echo  Voce ja tem uma chave! & pause >nul & goto :shop )
if %GOLD% LSS 20 ( echo  Gold insuficiente! & pause >nul & goto :shop )
set /a "GOLD=GOLD-20"
set "HAS_KEY=1"
echo  Chave misteriosa comprada!
pause >nul
goto :shop

:forest
cls
echo  === FLORESTA SOMBRIA ===
echo.
echo  Voce entra na floresta densa.
echo  De repente, um GOBLIN aparece!
echo.
pause >nul
call :battle "GOBLIN" 30 8 15
if %HP% LEQ 0 goto :death
echo.
echo  Voce encontra um bau com 20 gold!
set /a "GOLD=GOLD+20"
echo  Gold atual: %GOLD%
echo.
pause >nul
goto :village

:castle_gate
cls
echo  === PORTAO DO CASTELO ===
echo.
if "%HAS_KEY%"=="0" (
    echo  O portao esta trancado.
    echo  Voce precisa de uma chave para entrar.
    echo.
    pause >nul
    goto :village
)
echo  Voce usa a chave. O portao abre com um rangido...
pause >nul
goto :castle

:castle
cls
echo  === CASTELO DAS SOMBRAS ===
echo.
echo  Corredores escuros e tochas apagadas.
echo  No fundo, voce ve o SENHOR DAS SOMBRAS!
echo.
pause >nul
call :battle "SENHOR DAS SOMBRAS" 80 20 50
if %HP% LEQ 0 goto :death
goto :victory

:: :battle "NOME" HP_INIMIGO ATK_INIMIGO GOLD_RECOMPENSA
:battle
set "E_NOME=%~1"
set /a "E_HP=%~2"
set /a "E_ATK=%~3"
set /a "E_GOLD=%~4"

:battle_loop
cls
echo  === BATALHA: %E_NOME% ===
echo.
echo  Seu HP   : %HP%
echo  HP Inimigo: %E_HP%
echo.
echo  [1] Atacar
echo  [2] Fugir
echo.
set /p "OP= Escolha: "

if "%OP%"=="2" (
    echo  Voce fugiu!
    pause >nul
    goto :eof
)

set /a "DMG_PLAYER=ATK + (%RANDOM% %% 5)"
set /a "DMG_ENEMY=E_ATK + (%RANDOM% %% 5)"
set /a "E_HP=E_HP - DMG_PLAYER"
set /a "HP=HP - DMG_ENEMY"

echo.
echo  Voce causou %DMG_PLAYER% de dano!
echo  %E_NOME% causou %DMG_ENEMY% de dano!

if %E_HP% LEQ 0 (
    echo.
    echo  %E_NOME% foi derrotado!
    set /a "GOLD=GOLD+E_GOLD"
    echo  Voce ganhou %E_GOLD% gold!
    pause >nul
    goto :eof
)
if %HP% LEQ 0 goto :eof
pause >nul
goto :battle_loop

:death
cls
echo  ================================================
echo   VOCE MORREU...
echo  ================================================
echo.
echo  Sua jornada terminou aqui.
echo  Gold acumulado: %GOLD%
echo.
pause >nul
goto :eof

:victory
cls
echo  ================================================
echo   VOCE VENCEU!
echo  ================================================
echo.
echo  O Senhor das Sombras foi derrotado!
echo  A vila esta salva!
echo.
echo  Gold final: %GOLD%
echo  HP final  : %HP%
echo.
pause >nul
goto :eof

:quit
cls
echo  Ate a proxima aventureiro...
echo.
pause >nul
endlocal

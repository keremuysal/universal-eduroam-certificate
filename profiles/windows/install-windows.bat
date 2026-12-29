@echo off
chcp 65001 >nul
echo ====================================================
echo   eduroam Universal - Windows 10/11 Profile Setup
echo ====================================================
echo.
echo [1] EAP-TTLS / PAP (Turkiye'deki cogu universite: BTU, GSU, ITU, ODTU vb. ve Avrupa)
echo [2] PEAP / MSCHAPv2 (Microsoft AD / NPS kullanan universiteler: Koc, bazi ABD/UK universiteleri)
echo.
set /p choice="Seciminiz / Your choice (1 or 2): "

if "%choice%"=="1" (
    netsh wlan add profile filename="%~dp0eduroam-ttls-pap.xml"
    echo.
    echo [OK] EAP-TTLS/PAP profili yuklendi. Wi-Fi listesinden 'eduroam' agina baglanabilirsiniz.
) else if "%choice%"=="2" (
    netsh wlan add profile filename="%~dp0eduroam-peap.xml"
    echo.
    echo [OK] PEAP/MSCHAPv2 profili yuklendi. Wi-Fi listesinden 'eduroam' agina baglanabilirsiniz.
) else (
    echo Gecersiz secim / Invalid choice.
)

echo.
pause

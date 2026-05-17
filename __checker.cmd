@echo off
title ALL HASH CHECKER
color 0B

if "%~1"=="" (
    exit
)

set FILE=%~1

cls
echo ============================================
echo              ALL HASH CHECKER
echo ============================================
echo.
echo File :
echo %FILE%
echo.

for %%H in (
    MD2
    MD4
    MD5
    SHA1
    SHA256
    SHA384
    SHA512
) do (
    echo --------------------------------
    echo HASH : %%H
    echo --------------------------------

    certutil -hashfile "%FILE%" %%H 2>nul | find /v "certutil"

    echo.
)

echo Done.
pause
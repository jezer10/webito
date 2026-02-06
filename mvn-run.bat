@echo off
REM Script para ejecutar Maven con configuración correcta
REM Uso: mvn-run clean package cargo:run

setlocal enabledelayedexpansion
set M2_HOME=C:\Users\ninoj\AppData\Local\Temp\apache-maven-3.9.8
set PATH=!M2_HOME!\bin;!PATH!

%M2_HOME%\bin\mvn.cmd %*

# Script para ejecutar Maven con configuración correcta
# Uso: .\mvn-run.ps1 clean package cargo:run

$env:M2_HOME = "C:\Users\ninoj\AppData\Local\Temp\apache-maven-3.9.8"
$env:PATH = "$env:M2_HOME\bin;$env:PATH"

& "$env:M2_HOME\bin\mvn.cmd" @args

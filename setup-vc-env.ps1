# Configurar entorno de Visual Studio Build Tools para x64
$vcvarsPath = "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvarsall.bat"

# Ejecutar vcvarsall.bat y capturar el entorno resultante
$output = & cmd /c "`"$vcvarsPath`" x64 && set"

# Parsear las variables de entorno y aplicarlas
foreach ($line in $output) {
    if ($line -match '^([^=]+)=(.*)$') {
        $name = $matches[1]
        $value = $matches[2]
        if ($name -notmatch '^[=_]') {
            [Environment]::SetEnvironmentVariable($name, $value, "Process")
        }
    }
}

# Forzar PATH de VC Tools x64 (a veces vcvarsall no lo propaga bien en subprocess)
$vcToolsPath = "C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Tools\MSVC\14.44.35207\bin\HostX64\x64"
$currentPath = [Environment]::GetEnvironmentVariable("PATH", "Process")
if ($currentPath -notlike "*$vcToolsPath*") {
    [Environment]::SetEnvironmentVariable("PATH", "$vcToolsPath;$currentPath", "Process")
}

# Añadir Windows SDK lib path para x64
$windowsSdkVersion = "10.0.26100.0"
$windowsSdkLibPath = "C:\Program Files (x86)\Windows Kits\10\Lib\$windowsSdkVersion\um\x64"
$windowsSdkUcrtPath = "C:\Program Files (x86)\Windows Kits\10\Lib\$windowsSdkVersion\ucrt\x64"
$windowsSdkBinPath = "C:\Program Files (x86)\Windows Kits\10\bin\$windowsSdkVersion\x64"

$currentLib = [Environment]::GetEnvironmentVariable("LIB", "Process")
if ($currentLib -notlike "*$windowsSdkLibPath*") {
    [Environment]::SetEnvironmentVariable("LIB", "$currentLib;$windowsSdkLibPath;$windowsSdkUcrtPath", "Process")
}

# Añadir Windows SDK bin path al PATH (para cvtres.exe correcto - fix LNK1123/CVT1103)
$currentPath = [Environment]::GetEnvironmentVariable("PATH", "Process")
if ($currentPath -notlike "*$windowsSdkBinPath*") {
    [Environment]::SetEnvironmentVariable("PATH", "$windowsSdkBinPath;$currentPath", "Process")
}

# Añadir cargo al PATH
$cargoBin = "$env:USERPROFILE\.cargo\bin"
if ($env:PATH -notlike "*$cargoBin*") {
    $env:PATH += ";$cargoBin"
}

Write-Host "Entorno VC++ configurado para x64"
Write-Host "LIB incluye Windows SDK: $windowsSdkLibPath"
Write-Host "PATH incluye Windows SDK bin: $windowsSdkBinPath"
cargo --version
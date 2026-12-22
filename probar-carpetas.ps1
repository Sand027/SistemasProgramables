$ErrorActionPreference='Stop'
$root=Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid())
New-Item -ItemType Directory -Path $root | Out-Null
try {
    $script=Join-Path $root 'crear-carpetas-equipos.cmd'
    Copy-Item (Join-Path $PSScriptRoot 'crear-carpetas-equipos.cmd') $script
    & $script
    if ($LASTEXITCODE) { throw 'Error al crear equipos' }
    $docs=@(Get-ChildItem $root -Recurse -Filter README.md)
    if ($docs.Count -ne 26) { throw 'Faltan equipos' }
    foreach ($doc in $docs) {
        foreach ($name in 'firmware','servidor','interfaz','hardware','media','docs') {
            if (-not (Test-Path (Join-Path $doc.DirectoryName $name) -PathType Container)) { throw $name }
        }
        Set-Content -LiteralPath $doc.FullName -Value $doc.Directory.Name
    }
    & $script
    if ($LASTEXITCODE) { throw 'Error al repetir' }
    foreach ($doc in $docs) {
        if ((Get-Content -LiteralPath $doc.FullName) -ne $doc.Directory.Name) { throw $doc.FullName }
    }
    'OK 26 equipos y sus documentos'
} finally {
    if ((Split-Path $root -Parent) -eq [IO.Path]::GetTempPath().TrimEnd('\') -and (Split-Path $root -Leaf) -match '^[0-9a-f-]{36}$') {
        Remove-Item -LiteralPath $root -Recurse -Force
    }
}

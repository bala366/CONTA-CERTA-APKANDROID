$ErrorActionPreference='Stop'
Set-Location -LiteralPath $PSScriptRoot
$work=Join-Path $env:TEMP ('cc55-'+[guid]::NewGuid().ToString('N'))
$store=Join-Path $env:LOCALAPPDATA 'ContaCertaERP_Assinatura'
$file=Join-Path $store 'CHAVE_PRIVADA_NAO_PUBLICAR.txt'
$dest=Join-Path $PSScriptRoot 'Conta_Certa_V055.apk'
function Check([string]$name) { if ($LASTEXITCODE -ne 0) { throw "Falha em $name" } }
try {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    Write-Host 'Preparando o assinador do Conta Certa V055...'
    [IO.Compression.ZipFile]::ExtractToDirectory((Join-Path $PSScriptRoot 'ferramentas.zip'),$work)
    $java=Join-Path $work 'java\bin\java.exe'
    $jar=Join-Path $work 'apksigner.jar'
    $ks=Join-Path $work 'assinatura.p12'
    New-Item -ItemType Directory -Force -Path $store | Out-Null
    $new=!(Test-Path -LiteralPath $file)
    if ($new) {
        Write-Host 'Criando chave de assinatura permanente neste usuario do Windows.'
        $env:CC_PASS=[guid]::NewGuid().ToString('N')
        & "$work\java\bin\keytool.exe" -genkeypair -alias contacerta -keyalg RSA -keysize 3072 -validity 12784 -dname 'CN=Conta Certa ERP Android' -storetype PKCS12 -keystore $ks -storepass:env CC_PASS -keypass:env CC_PASS
        Check 'criacao da chave'
    } else {
        Write-Host 'Usando a chave existente.'
        $data=[IO.File]::ReadAllText($file).Trim()
        if (!($data -match '^([a-fA-F0-9]{32}):([a-zA-Z0-9+/=]+)$')) { throw 'Chave anterior invalida. Recupere a copia original.' }
        $env:CC_PASS=$Matches[1]
        [IO.File]::WriteAllBytes($ks,[Convert]::FromBase64String($Matches[2]))
    }
    $out=Join-Path $work 'assinado.apk'
    & $java -jar $jar sign --ks $ks --ks-type PKCS12 --ks-pass env:CC_PASS --key-pass env:CC_PASS --out $out (Join-Path $PSScriptRoot 'ContaCerta.release')
    Check 'assinatura'
    & $java -jar $jar verify --verbose --print-certs $out
    Check 'verificacao do APK'
    if ($new) {
        $private=$env:CC_PASS+':'+[Convert]::ToBase64String([IO.File]::ReadAllBytes($ks))
        $pending=Join-Path $store ([guid]::NewGuid().ToString('N')+'.tmp')
        [IO.File]::WriteAllText($pending,$private,[Text.Encoding]::ASCII)
        [IO.File]::Move($pending,$file)
    }
    Copy-Item -LiteralPath $out -Destination $dest -Force
    Write-Host "APK gerado: $dest"
    Write-Host "Guarde uma copia privada da chave para as atualizacoes: $file"
} catch { Write-Host $_.Exception.Message -ForegroundColor Red; exit 1 }
finally {
    Remove-Item Env:CC_PASS -ErrorAction SilentlyContinue
    if (Test-Path -LiteralPath $work) { Remove-Item -LiteralPath $work -Recurse -Force -ErrorAction SilentlyContinue }
}

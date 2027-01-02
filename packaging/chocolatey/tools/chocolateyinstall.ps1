$ErrorActionPreference = 'Stop'
$tools = Split-Path -Parent $MyInvocation.MyCommand.Definition

Install-ChocolateyZipPackage -PackageName 'lambda-tromp' `
    -Url64bit 'https://github.com/glime32/lambda-tromp/releases/download/v1.1.0/lambda-tromp-1.1.0-windows-x86_64.zip' `
    -Checksum64 '4dff677c25b10d4c7a7fd09625c72dc6eed2e276f17e0d3de1ffb2782b31fd85' -ChecksumType64 'sha256' `
    -UnzipLocation $tools

# keeps Chocolatey from putting the bundled Python on the PATH
Get-ChildItem "$tools\runtime" -Filter *.exe | ForEach-Object { Set-Content -Path "$($_.FullName).ignore" -Value '' }

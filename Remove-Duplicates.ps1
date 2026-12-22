Add-Type -AssemblyName Microsoft.VisualBasic

$folder = Read-Host "Enter folder path"

$files = Get-ChildItem -LiteralPath $folder -File

$duplicates = $files |
    Get-FileHash -Algorithm SHA256 |
    Group-Object Hash |
    Where-Object { $_.Count -gt 1 }

foreach ($group in $duplicates) {
    $group.Group | Select-Object -Skip 1 | ForEach-Object {

        [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteFile(
            $_.Path,
            'OnlyErrorDialogs',
            'SendToRecycleBin'
        )

        Write-Host "Removed duplicate:" $_.Path
    }
}

Write-Host "Duplicate removal completed."
function Get-LiteralPath {
    param ([string]$path)

    (Get-Item -LiteralPath "$PSScriptRoot\$path")
}
function Get-ScriptPaths {
    [PSCustomObject]@{
        IconHelper = (Get-LiteralPath "..\cs\IPI Windows Icon Helper.cs")
        IconPicker = (Get-LiteralPath "..\psm\IPI Windows Icon Picker - Icons.psm1")
    }
}

Export-ModuleMember -Function Get-ScriptPaths
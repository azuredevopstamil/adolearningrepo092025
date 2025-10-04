get-childitem -path .\*.ps1 | foreach-object { 
    $content = get-content $_.FullName
    $newContent = $content -replace '(\$version\s*=\s*")[^"]+(")', "`$1v2.0`$2"
    $newContent | set-content $_.FullName
}